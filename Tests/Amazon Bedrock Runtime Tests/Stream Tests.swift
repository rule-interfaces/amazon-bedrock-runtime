import Amazon_Bedrock_Runtime
import Amazon_Event_Stream
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Stream Tests` {}

extension `Stream Tests` {
    static func answering(
        _ events: [Amazon.EventStream.Event],
        headers: HTTP.Message.Headers = []
    ) throws -> Amazon.BedrockRuntime.API {
        let content = try events.flatMap { try $0.message.bytes() }
        return Amazon.BedrockRuntime.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            HTTP.Router.Response(status: .ok, headers: headers, content: content)
        })
    }

    static func event(_ name: String, _ json: String) -> Amazon.EventStream.Event { .event(name, payload: bytes(json)) }

    static let start = event("messageStart", "{\"role\":\"assistant\"}")
    static let delta = event("contentBlockDelta", "{\"contentBlockIndex\":0,\"delta\":{\"text\":\"hello\"}}")
    static let stop = event("messageStop", "{\"stopReason\":\"end_turn\"}")
    static let metadata = event("metadata", "{\"usage\":{\"inputTokens\":1,\"outputTokens\":2,\"totalTokens\":3},\"metrics\":{\"latencyMs\":4}}")

    static func converse(_ events: [Amazon.EventStream.Event]) async throws -> [Amazon.BedrockRuntime.ConverseStreamOutput] {
        let bedrock = try answering(events)
        var parts: [Amazon.BedrockRuntime.ConverseStreamOutput] = []
        for try await part in try await bedrock.modelValue.converseStream(modelId: "m", .init()) { parts.append(part) }
        return parts
    }

    @Test
    func `a conversation's events are given as they arrive, up to the end Bedrock states`() async throws {
        let parts = try await Self.converse([Self.start, Self.delta, Self.stop, Self.metadata])

        #expect(parts.count == 4)
        #expect(parts[0] == .messageStart(.init(role: .assistant)))
        #expect(parts[1] == .contentBlockDelta(.init(delta: .text("hello"), contentBlockIndex: 0)))
        #expect(parts[3] == .metadata(.init(usage: .init(inputTokens: 1, outputTokens: 2, totalTokens: 3), metrics: .init(latencyMs: 4))))
    }

    @Test
    func `a conversation that stops before its metadata is cut, and throws`() async {
        await #expect(throws: (any Swift.Error).self) { try await Self.converse([Self.start, Self.delta, Self.stop]) }
    }

    @Test
    func `an exception in a stream throws Amazon's code and message`() async {
        let exception = Amazon.EventStream.Event.exception("throttlingException", payload: bytes("{\"message\":\"slow down\"}"))
        do {
            _ = try await Self.converse([Self.start, exception])
            Issue.record("the stream ended without a failure")
        } catch let error as Amazon.BedrockRuntime.Failure {
            #expect(error == .refused(.internalServerError, reason: .init(code: "throttlingException", message: "slow down")))
        } catch {
            Issue.record("another failure: \(error)")
        }
    }

    @Test
    func `an invoked model's stream gives its headers before its parts`() async throws {
        var headers: HTTP.Message.Headers = []
        headers.append(HTTP.Field(name: .init(unchecked: "X-Amzn-Bedrock-Content-Type"), value: .init(unchecked: "application/json")))
        headers.append(HTTP.Field(name: .init(unchecked: "X-Amzn-Bedrock-Service-Tier"), value: .init(unchecked: "flex")))
        let bedrock = try Self.answering([Self.event("chunk", "{\"bytes\":\"aGk=\"}")], headers: headers)

        let reply = try await bedrock.modelValue.invokeModelWithResponseStream(modelId: "m", .init(), .init(bytes("{}")))
        var parts: [Amazon.BedrockRuntime.ResponseStream] = []
        for try await part in reply.body { parts.append(part) }

        #expect(reply.headers.xAmznBedrockContentType == "application/json")
        #expect(reply.headers.xAmznBedrockServiceTier == .flex)
        #expect(parts == [.chunk(.init(bytes: .init(bytes: bytes("hi"))))])
    }
}

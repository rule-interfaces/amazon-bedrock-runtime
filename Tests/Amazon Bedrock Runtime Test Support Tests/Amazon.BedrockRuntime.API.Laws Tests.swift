import Amazon_Bedrock_Runtime
import Amazon_Bedrock_Runtime_Test_Support
import Testing

@Suite struct `Amazon.BedrockRuntime.API.Laws Tests` {}

extension `Amazon.BedrockRuntime.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.BedrockRuntime.API.ModelValue.Request.Converse(messages: [.init(role: .user, content: [.text("hi")])])
        let call: Amazon.BedrockRuntime.API.Call = .modelValue(.converse(modelId: "m", request))
        let sent = try Amazon.BedrockRuntime.API.router.request(for: call).content
        let bedrock = Amazon.BedrockRuntime.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            let reply =
                "{\"output\":{\"message\":{\"role\":\"assistant\",\"content\":[{\"text\":\"hello\"}]}},\"stopReason\":\"end_turn\","
                + "\"usage\":{\"inputTokens\":1,\"outputTokens\":2,\"totalTokens\":3},\"metrics\":{\"latencyMs\":4}}"
            return HTTP.Router.Response(status: .ok, headers: [], content: reply.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.BedrockRuntime.API.Laws.reads(call))
        #expect(try await bedrock.modelValue.converse(modelId: "m", request).stopReason == .endTurn)
    }
}

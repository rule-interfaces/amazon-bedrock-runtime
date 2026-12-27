import Amazon_Bedrock_Runtime
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.BedrockRuntime.Failure.Refusal Tests` {}

extension `Amazon.BedrockRuntime.Failure.Refusal Tests` {
    static func answered(_ body: String, headers: HTTP.Message.Headers = []) -> Amazon.BedrockRuntime.API {
        Amazon.BedrockRuntime.API(sending: { _ in HTTP.Router.Response(status: .badRequest, headers: headers, content: bytes(body)) })
    }

    @Test
    func `a refusal holds Amazon's code, its message and the request's id`() async {
        var headers: HTTP.Message.Headers = []
        headers.append(HTTP.Field(name: .init(unchecked: "x-amzn-errortype"), value: .init(unchecked: "ValidationException:http://internal.amazon.com/")))
        headers.append(HTTP.Field(name: .init(unchecked: "x-amzn-requestid"), value: .init(unchecked: "c6104cbe")))
        let bedrock = Self.answered("{\"message\":\"no such model\"}", headers: headers)
        let refused = Amazon.BedrockRuntime.Failure.refused(
            .badRequest,
            reason: .init(code: "ValidationException", message: "no such model", request: "c6104cbe")
        )

        await #expect(throws: refused) { _ = try await bedrock.modelValue.converse(modelId: "m", .init()) }
    }

    @Test(arguments: ["", "<html>busy</html>", "busy"])
    func `a refusal that is not Amazon's document keeps its status alone`(body: String) async {
        let bedrock = Self.answered(body)

        await #expect(throws: Amazon.BedrockRuntime.Failure.refused(.badRequest, reason: nil)) {
            _ = try await bedrock.modelValue.converse(modelId: "m", .init())
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let refused = Amazon.BedrockRuntime.Failure.refused(.badRequest, reason: .init(code: "ValidationException", message: "no", request: "c6104cbe"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try Amazon.BedrockRuntime.Failure.refusal.serialize(refused, into: &response)

        #expect(response.status == .badRequest)
        #expect(try Amazon.BedrockRuntime.Failure.refusal.parse(&response) == refused)
    }
}

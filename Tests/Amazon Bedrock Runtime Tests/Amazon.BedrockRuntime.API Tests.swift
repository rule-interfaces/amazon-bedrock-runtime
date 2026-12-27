import Amazon_Bedrock_Runtime
import Amazon_Bedrock_Runtime_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Amazon.BedrockRuntime.API Tests` {}

extension `Amazon.BedrockRuntime.API Tests` {
    static let message = Amazon.BedrockRuntime.Message(role: .user, content: [.text("hi")])

    static let calls: [(Amazon.BedrockRuntime.API.Call, String, String)] = [
        (.guardrail(.version(.applyGuardrail(guardrailIdentifier: "g", guardrailVersion: "1", .init(source: .input, content: [])))), "POST", "/guardrail/g/version/1/apply"),
        (.modelValue(.converse(modelId: "m", .init(messages: [message]))), "POST", "/model/m/converse"),
        (.modelValue(.converseStream(modelId: "m", .init(messages: [message]))), "POST", "/model/m/converse-stream"),
        (.modelValue(.countTokens(modelId: "m", .init(input: .invokeModel(.init(body: .init(bytes: bytes("{}"))))))), "POST", "/model/m/count-tokens"),
        (.modelValue(.invokeModel(modelId: "m", .init(), .init(bytes("{}")))), "POST", "/model/m/invoke"),
        (.modelValue(.invokeModelWithResponseStream(modelId: "m", .init(), .init(bytes("{}")))), "POST", "/model/m/invoke-with-response-stream"),
        (.asyncInvoke(.getAsyncInvoke(invocationArn: "a")), "GET", "/async-invoke/a"),
        (.asyncInvoke(.listAsyncInvokes(.init(maxResults: 5))), "GET", "/async-invoke?maxResults=5"),
        (
            .asyncInvoke(.startAsyncInvoke(.init(modelId: "m", modelInput: JSON.object([]), outputDataConfig: .s3OutputDataConfig(.init(s3Uri: "s3://bucket/out"))))),
            "POST", "/async-invoke"
        ),
        (.guardrailChecks(.invoke(.invokeGuardrailChecks(.init(messages: [], checks: .init())))), "POST", "/guardrail-checks/invoke"),
    ]

    @Test(arguments: calls)
    func `each call is written to Amazon's method and address, and read back as it was`(
        call: Amazon.BedrockRuntime.API.Call,
        method: String,
        address: String
    ) throws {
        let request = try Amazon.BedrockRuntime.API.router.request(for: call)

        #expect(request.method.rawValue == method)
        #expect(request.target.reference == address)
        #expect(try Amazon.BedrockRuntime.API.Laws.reads(call))
    }

    @Test
    func `the headers of an invocation are sent beside its body`() throws {
        let call = Amazon.BedrockRuntime.API.Call.modelValue(
            .invokeModel(modelId: "m", .init(xAmznBedrockGuardrailIdentifier: "g", xAmznBedrockGuardrailVersion: "1"), .init(bytes("{}")))
        )
        let request = try Amazon.BedrockRuntime.API.router.request(for: call)

        #expect(request.headers[.init(unchecked: "X-Amzn-Bedrock-GuardrailIdentifier")].first?.text == "g")
        #expect(request.headers[.init(unchecked: "X-Amzn-Bedrock-GuardrailVersion")].first?.text == "1")
        #expect(text(request.content) == "{}")
    }
}

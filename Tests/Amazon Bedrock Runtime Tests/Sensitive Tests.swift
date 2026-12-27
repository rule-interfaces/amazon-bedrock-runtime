import Amazon_Bedrock_Runtime
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"
    static let encoded = "aHVudGVyMg=="

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret) && !text.contains(encoded) && !text.contains("104"), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a call whose body is nothing but a prompt prints none of it, and sends it`() throws {
        let calls: [Amazon.BedrockRuntime.API.Call] = [
            .modelValue(.invokeModel(modelId: "m", .init(), .init(bytes(Self.secret)))),
            .modelValue(.invokeModelWithResponseStream(modelId: "m", .init(), .init(bytes(Self.secret)))),
        ]
        for call in calls {
            Self.expectHidden(call)
            #expect(text(try Amazon.BedrockRuntime.API.router.request(for: call).content) == Self.secret)
        }
    }

    @Test
    func `a request that holds a prompt within prints none of it`() {
        let body = Amazon.BedrockRuntime.InvokeModelTokensRequest(body: .init(bytes: bytes(Self.secret)))
        Self.expectHidden(Amazon.BedrockRuntime.API.Call.modelValue(.countTokens(modelId: "m", .init(input: .invokeModel(body)))))
        Self.expectHidden(
            Amazon.BedrockRuntime.API.Call.asyncInvoke(
                .startAsyncInvoke(
                    .init(
                        modelId: "m",
                        modelInput: JSON.string(Self.secret),
                        outputDataConfig: .s3OutputDataConfig(.init(s3Uri: "s3://bucket/out"))
                    )
                )
            )
        )
        Self.expectHidden(
            Amazon.BedrockRuntime.API.Call.modelValue(.converse(modelId: "m", .init(requestMetadata: ["user": Self.secret])))
        )
    }

    @Test
    func `a streamed part prints none of its bytes`() {
        Self.expectHidden(Amazon.BedrockRuntime.ResponseStream.chunk(.init(bytes: .init(bytes: bytes(Self.secret)))))
    }

    @Test
    func `a reply that cannot be read throws a failure without its words`() async throws {
        let bedrock = Amazon.BedrockRuntime.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"inputTokens\":\"\(Self.secret)\"}"))
        })
        do throws(Amazon.BedrockRuntime.Failure) {
            _ = try await bedrock.modelValue.countTokens(modelId: "m", .init(input: .converse(.init())))
            Issue.record("the reply was read")
        } catch {
            #expect(error == .unreadable)
            for text in printed(error) { #expect(!text.contains(Self.secret)) }
        }
    }
}

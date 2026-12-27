#if HTTPClient
    import Amazon_Bedrock_Runtime
    import Amazon_Bedrock_Runtime_HTTP_Client
    import Amazon_Signature
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.BedrockRuntime Tests` {}

    extension `Amazon.BedrockRuntime Tests` {
        @Test
        func `a call goes to its region's address, signed for that region and for Bedrock`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"inputTokens\":7}"))
            }
            let credential = Amazon.Signature.Credential(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")
            let client = Amazon.BedrockRuntime.client(credential: credential, region: "eu-west-1", now: { 1_440_938_160 }, over: network)
            let bedrock = Amazon.BedrockRuntime.API(over: client)
            let input = Amazon.BedrockRuntime.CountTokensInput.converse(.init(messages: [.init(role: .user, content: [.text("hi")])]))

            let count = try await bedrock.modelValue.countTokens(modelId: "amazon.nova-micro-v1:0", .init(input: input))
            let request = try #require(asked.withLock { $0.first })

            #expect(count.inputTokens == 7)
            #expect(request.method == .post)
            #expect(request.target.reference == "https://bedrock-runtime.eu-west-1.amazonaws.com/model/amazon.nova-micro-v1%3A0/count-tokens")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/bedrock/aws4_request, "))
            #expect(text(request.content) == "{\"input\":{\"converse\":{\"messages\":[{\"role\":\"user\",\"content\":[{\"text\":\"hi\"}]}]}}}")
        }

        @Test
        func `each address of a region is the one the model's rules give`() {
            #expect(Amazon.BedrockRuntime.origin(region: "eu-west-1") == "https://bedrock-runtime.eu-west-1.amazonaws.com")
        }
    }
#endif

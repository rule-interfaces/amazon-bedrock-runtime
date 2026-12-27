#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Bedrock_Runtime
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import JSON
    import Testing

    extension Allocations {
        static func path(answering body: String) -> Amazon.BedrockRuntime.Path {
            let content = body.utf8.map(Byte.init(bitPattern:))
            let headers: HTTP.Message.Headers = [
                HTTP.Field(name: .init(unchecked: "X-Amzn-Bedrock-Content-Type"), value: .init(unchecked: "application/json")),
                HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")),
            ]
            let api = Amazon.BedrockRuntime.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: headers, content: content)
            })
            return Amazon.BedrockRuntime.Path(api)
        }

        @Test
        func `Steps of the chain of calls`() {
            let api = Amazon.BedrockRuntime.API(sending: { _ in HTTP.Router.Response(status: .ok) })
            let path = Amazon.BedrockRuntime.Path(api)
            Self.record("Amazon.BedrockRuntime.Path.init(_:)", expected: 0) {
                Benchmark.consume(Amazon.BedrockRuntime.Path(api))
            }
            Self.record("Amazon.BedrockRuntime.Path.guardrail", expected: 0) {
                Benchmark.consume(path.guardrail)
            }
            Self.record("Amazon.BedrockRuntime.Path.model", expected: 0) {
                Benchmark.consume(path.model)
            }
            Self.record("Amazon.BedrockRuntime.Path.asyncInvoke", expected: 0) {
                Benchmark.consume(path.asyncInvoke)
            }
            Self.record("Amazon.BedrockRuntime.Path.guardrailChecks", expected: 0) {
                Benchmark.consume(path.guardrailChecks)
            }
            Self.record("Amazon.BedrockRuntime.Path.GuardrailChecks.invoke", expected: 0) {
                Benchmark.consume(path.guardrailChecks.invoke)
            }
            Self.record("Amazon.BedrockRuntime.Path.guardrailIdentifier(_:)", expected: 0) {
                Benchmark.consume(path.guardrailIdentifier("g"))
            }
            Self.record("Amazon.BedrockRuntime.Path.GuardrailIdentifier.version", expected: 0) {
                Benchmark.consume(path.guardrailIdentifier("g").version)
            }
            Self.record("Amazon.BedrockRuntime.Path.GuardrailIdentifier.guardrailVersion(_:)", expected: 0) {
                Benchmark.consume(path.guardrailIdentifier("g").guardrailVersion("1"))
            }
            Self.record("Amazon.BedrockRuntime.Path.model(_:)", expected: 0) {
                Benchmark.consume(path.model("m"))
            }
            Self.record("Amazon.BedrockRuntime.Path.invocationArn(_:)", expected: 0) {
                Benchmark.consume(path.invocationArn("a"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call AsyncInvoke.listAsyncInvokes of the chain`() async {
            let path = Self.path(answering: "{}")
            Self.record("Amazon.BedrockRuntime.Path.AsyncInvoke.listAsyncInvokes(submitTimeAfter:submitTimeBefore:statusEquals:maxResults:nextToken:sortBy:sortOrder:)", expected: 6) {
                do { Benchmark.consume(try await path.asyncInvoke.listAsyncInvokes()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call AsyncInvoke.startAsyncInvoke of the chain`() async {
            let path = Self.path(answering: "{\"invocationArn\":\"a\"}")
            Self.record("Amazon.BedrockRuntime.Path.AsyncInvoke.startAsyncInvoke(modelId:modelInput:outputDataConfig:clientRequestToken:tags:)", expected: 17) {
                do {
                    Benchmark.consume(try await path.asyncInvoke.startAsyncInvoke(modelId: "m", modelInput: JSON.object([]), outputDataConfig: .s3OutputDataConfig(.init(s3Uri: "s3://bucket"))))
                } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call GuardrailChecks.Invoke.invokeGuardrailChecks of the chain`() async {
            let path = Self.path(answering: "")
            Self.record("Amazon.BedrockRuntime.Path.GuardrailChecks.Invoke.invokeGuardrailChecks(messages:checks:)", expected: 14) {
                do { Benchmark.consume(try await path.guardrailChecks.invoke.invokeGuardrailChecks(messages: [], checks: .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call GuardrailIdentifier.GuardrailVersion.applyGuardrail of the chain`() async {
            let path = Self.path(answering: "")
            Self.record("Amazon.BedrockRuntime.Path.GuardrailIdentifier.GuardrailVersion.applyGuardrail(source:content:outputScope:)", expected: 20) {
                do { Benchmark.consume(try await path.guardrailIdentifier("g").guardrailVersion("1").applyGuardrail(source: .input, content: [])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ModelStep.converse of the chain`() async {
            let path = Self.path(
                answering:
                    "{\"output\":{\"message\":{\"role\":\"assistant\",\"content\":[]}},\"stopReason\":\"end_turn\",\"usage\":{\"inputTokens\":1,\"outputTokens\":1,\"totalTokens\":2},\"metrics\":{\"latencyMs\":1}}"
            )
            Self.record(
                "Amazon.BedrockRuntime.Path.ModelStep.converse(messages:system:inferenceConfig:toolConfig:guardrailConfig:projectIdentifier:additionalModelRequestFields:promptVariables:additionalModelResponseFieldPaths:requestMetadata:performanceConfig:serviceTier:outputConfig:)",
                expected: 24
            ) {
                do { Benchmark.consume(try await path.model("m").converse()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ModelStep.converseStream of the chain`() async {
            let path = Self.path(answering: "")
            Self.record(
                "Amazon.BedrockRuntime.Path.ModelStep.converseStream(messages:system:inferenceConfig:toolConfig:guardrailConfig:projectIdentifier:additionalModelRequestFields:promptVariables:additionalModelResponseFieldPaths:requestMetadata:performanceConfig:serviceTier:outputConfig:)",
                expected: 20
            ) {
                do { Benchmark.consume(try await path.model("m").converseStream()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ModelStep.countTokens of the chain`() async {
            let path = Self.path(answering: "{\"inputTokens\":1}")
            Self.record("Amazon.BedrockRuntime.Path.ModelStep.countTokens(input:)", expected: 16) {
                do { Benchmark.consume(try await path.model("m").countTokens(input: .converse(.init()))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ModelStep.invokeModel of the chain`() async {
            let path = Self.path(answering: "")
            Self.record("Amazon.BedrockRuntime.Path.ModelStep.invokeModel(_:_:)", expected: 21) {
                do { Benchmark.consume(try await path.model("m").invokeModel(.init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ModelStep.invokeModelWithResponseStream of the chain`() async {
            let path = Self.path(answering: "")
            Self.record("Amazon.BedrockRuntime.Path.ModelStep.invokeModelWithResponseStream(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.model("m").invokeModelWithResponseStream(.init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ModelStep.invokeModelReply of the chain`() async {
            let path = Self.path(answering: "")
            Self.record("Amazon.BedrockRuntime.Path.ModelStep.invokeModelReply(_:_:)", expected: 21) {
                do { Benchmark.consume(try await path.model("m").invokeModelReply(.init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ModelStep.invokeModelWithResponseStreamReply of the chain`() async {
            let path = Self.path(answering: "")
            Self.record("Amazon.BedrockRuntime.Path.ModelStep.invokeModelWithResponseStreamReply(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.model("m").invokeModelWithResponseStreamReply(.init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call InvocationArn.getAsyncInvoke of the chain`() async {
            let path = Self.path(answering: "")
            Self.record("Amazon.BedrockRuntime.Path.InvocationArn.getAsyncInvoke()", expected: 9) {
                do { Benchmark.consume(try await path.invocationArn("a").getAsyncInvoke()) } catch {}
            }
        }
    }
#endif

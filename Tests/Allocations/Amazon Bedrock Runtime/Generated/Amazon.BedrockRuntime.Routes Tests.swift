#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Bedrock_Runtime
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonBedrockRuntimeContracts.API.Guardrail.Version.ApplyGuardrail.route", expected: 4) {
                Benchmark.consume(AmazonBedrockRuntimeContracts.API.Guardrail.Version.ApplyGuardrail.route)
            }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.Converse.route", expected: 3) { Benchmark.consume(AmazonBedrockRuntimeContracts.API.ModelValue.Converse.route) }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.ConverseStream.route", expected: 3) { Benchmark.consume(AmazonBedrockRuntimeContracts.API.ModelValue.ConverseStream.route) }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.CountTokens.route", expected: 3) { Benchmark.consume(AmazonBedrockRuntimeContracts.API.ModelValue.CountTokens.route) }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModel.route", expected: 3) { Benchmark.consume(AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModel.route) }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModelWithResponseStream.route", expected: 3) {
                Benchmark.consume(AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModelWithResponseStream.route)
            }
            Self.record("AmazonBedrockRuntimeContracts.API.AsyncInvoke.GetAsyncInvoke.route", expected: 2) { Benchmark.consume(AmazonBedrockRuntimeContracts.API.AsyncInvoke.GetAsyncInvoke.route) }
            Self.record("AmazonBedrockRuntimeContracts.API.AsyncInvoke.ListAsyncInvokes.route", expected: 2) {
                Benchmark.consume(AmazonBedrockRuntimeContracts.API.AsyncInvoke.ListAsyncInvokes.route)
            }
            Self.record("AmazonBedrockRuntimeContracts.API.AsyncInvoke.StartAsyncInvoke.route", expected: 2) {
                Benchmark.consume(AmazonBedrockRuntimeContracts.API.AsyncInvoke.StartAsyncInvoke.route)
            }
            Self.record("AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.InvokeGuardrailChecks.route", expected: 3) {
                Benchmark.consume(AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.InvokeGuardrailChecks.route)
            }
        }
    }
#endif

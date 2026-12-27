#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Bedrock_Runtime
    import Benchmark
    import HTTP
    import Testing

    extension Allocations {
        @Test
        func `Mirrors that hide a prompt`() {
            let invoke = Amazon.BedrockRuntime.API.ModelValue.InvokeModel.Input(modelId: "m", headers: .init(), request: .init([]))
            let stream = Amazon.BedrockRuntime.API.ModelValue.InvokeModelWithResponseStream.Input(modelId: "m", headers: .init(), request: .init([]))
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModel.Input.customMirror", expected: 4) { Benchmark.consume(invoke.customMirror) }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModelWithResponseStream.Input.customMirror", expected: 4) {
                Benchmark.consume(stream.customMirror)
            }
        }
    }
#endif

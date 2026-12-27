#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Bedrock_Runtime
    import Benchmark
    import HTTP
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Mirrors of a call that hide a prompt`() {
            let invoke = Amazon.BedrockRuntime.API.ModelValue.InvokeModel.Input(modelId: "m", .init(), .init([]))
            let stream = Amazon.BedrockRuntime.API.ModelValue.InvokeModelWithResponseStream.Input(modelId: "m", .init(), .init([]))
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModel.Input.customMirror", expected: 4) { Benchmark.consume(invoke.customMirror) }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModelWithResponseStream.Input.customMirror", expected: 4) {
                Benchmark.consume(stream.customMirror)
            }
        }

        @Test
        func `Mirrors of a request that hide a value`() {
            let converse = Amazon.BedrockRuntime.API.ModelValue.Request.Converse()
            let stream = Amazon.BedrockRuntime.API.ModelValue.Request.ConverseStream()
            let start = Amazon.BedrockRuntime.API.AsyncInvoke.Request.StartAsyncInvoke(
                modelId: "m",
                modelInput: JSON.object([]),
                outputDataConfig: .s3OutputDataConfig(.init(s3Uri: "s3://bucket"))
            )
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.Request.Converse.customMirror", expected: 9) { Benchmark.consume(converse.customMirror) }
            Self.record("AmazonBedrockRuntimeContracts.API.ModelValue.Request.ConverseStream.customMirror", expected: 9) { Benchmark.consume(stream.customMirror) }
            Self.record("AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.StartAsyncInvoke.customMirror", expected: 5) { Benchmark.consume(start.customMirror) }
        }
    }
#endif

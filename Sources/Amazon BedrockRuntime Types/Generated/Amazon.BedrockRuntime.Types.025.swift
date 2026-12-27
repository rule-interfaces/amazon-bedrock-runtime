public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvokeGuardrailChecksResponse: Hashable, Sendable, JSON.Coded {
        public var results: Amazon.BedrockRuntime.GuardrailChecksResults
        public var usage: Amazon.BedrockRuntime.GuardrailChecksUsageResults

        public init(results: Amazon.BedrockRuntime.GuardrailChecksResults, usage: Amazon.BedrockRuntime.GuardrailChecksUsageResults) {
            self.results = results
            self.usage = usage
        }
    }
}

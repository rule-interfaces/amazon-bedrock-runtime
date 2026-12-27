public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksContentFilterResult: Hashable, Sendable, JSON.Coded {
        public var results: [Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry]

        public init(results: [Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry]) {
            self.results = results
        }
    }
}

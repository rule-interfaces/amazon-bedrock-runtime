public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksSensitiveInformationResult: Hashable, Sendable, JSON.Coded {
        public var results: [Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationResultEntry]
        public var truncated: Bool?

        public init(results: [Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationResultEntry], truncated: Bool? = nil) {
            self.results = results
            self.truncated = truncated
        }
    }
}

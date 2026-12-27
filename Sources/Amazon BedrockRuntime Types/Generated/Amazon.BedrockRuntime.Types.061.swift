public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailContentPolicyAssessment: Hashable, Sendable, JSON.Coded {
        public var filters: [Amazon.BedrockRuntime.GuardrailContentFilter]

        public init(filters: [Amazon.BedrockRuntime.GuardrailContentFilter]) {
            self.filters = filters
        }
    }
}

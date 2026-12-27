public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailContextualGroundingPolicyAssessment: Hashable, Sendable, JSON.Coded {
        public var filters: [Amazon.BedrockRuntime.GuardrailContextualGroundingFilter]?

        public init(filters: [Amazon.BedrockRuntime.GuardrailContextualGroundingFilter]? = nil) {
            self.filters = filters
        }
    }
}

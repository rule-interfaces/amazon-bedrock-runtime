public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksPromptAttackConfig: Hashable, Sendable, JSON.Coded {
        public var categories: [Amazon.BedrockRuntime.GuardrailChecksPromptAttackCategoryConfig]

        public init(categories: [Amazon.BedrockRuntime.GuardrailChecksPromptAttackCategoryConfig]) {
            self.categories = categories
        }
    }
}

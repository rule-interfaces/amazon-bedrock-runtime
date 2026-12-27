public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksContentFilterConfig: Hashable, Sendable, JSON.Coded {
        public var categories: [Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig]

        public init(categories: [Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig]) {
            self.categories = categories
        }
    }
}

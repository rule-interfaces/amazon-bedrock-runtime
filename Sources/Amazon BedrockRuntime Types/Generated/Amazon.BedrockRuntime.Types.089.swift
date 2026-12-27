import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptRouterTrace: Hashable, Sendable, JSON.Coded {
        @Named("invokedModelId")
        public var invokedModelId: String?

        public init(invokedModelId: String? = nil) {
            self.invokedModelId = invokedModelId
        }
    }
}

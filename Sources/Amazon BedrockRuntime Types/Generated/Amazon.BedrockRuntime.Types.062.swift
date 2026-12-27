import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailWordPolicyAssessment: Hashable, Sendable, JSON.Coded {
        @Named("customWords")
        public var customWords: [Amazon.BedrockRuntime.GuardrailCustomWord]
        @Named("managedWordLists")
        public var managedWordLists: [Amazon.BedrockRuntime.GuardrailManagedWord]

        public init(customWords: [Amazon.BedrockRuntime.GuardrailCustomWord], managedWordLists: [Amazon.BedrockRuntime.GuardrailManagedWord]) {
            self.customWords = customWords
            self.managedWordLists = managedWordLists
        }
    }
}

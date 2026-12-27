public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningTranslationOption: Hashable, Sendable, JSON.Coded {
        public var translations: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation]?

        public init(translations: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation]? = nil) {
            self.translations = translations
        }
    }
}

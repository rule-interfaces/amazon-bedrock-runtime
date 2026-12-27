import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningTranslationAmbiguousFinding: Hashable, Sendable, JSON.Coded {
        public var options: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslationOption]?
        @Named("differenceScenarios")
        public var differenceScenarios: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario]?

        public init(options: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslationOption]? = nil, differenceScenarios: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario]? = nil) {
            self.options = options
            self.differenceScenarios = differenceScenarios
        }
    }
}

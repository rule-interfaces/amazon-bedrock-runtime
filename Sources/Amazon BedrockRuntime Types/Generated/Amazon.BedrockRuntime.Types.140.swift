import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningImpossibleFinding: Hashable, Sendable, JSON.Coded {
        public var translation: Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation?
        @Named("contradictingRules")
        public var contradictingRules: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningRule]?
        @Named("logicWarning")
        public var logicWarning: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning?

        public init(
            translation: Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation? = nil,
            contradictingRules: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningRule]? = nil,
            logicWarning: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning? = nil
        ) {
            self.translation = translation
            self.contradictingRules = contradictingRules
            self.logicWarning = logicWarning
        }
    }
}

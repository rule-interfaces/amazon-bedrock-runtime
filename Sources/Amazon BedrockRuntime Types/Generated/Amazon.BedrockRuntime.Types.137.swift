import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningValidFinding: Hashable, Sendable, JSON.Coded {
        public var translation: Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation?
        @Named("claimsTrueScenario")
        public var claimsTrueScenario: Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario?
        @Named("supportingRules")
        public var supportingRules: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningRule]?
        @Named("logicWarning")
        public var logicWarning: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning?

        public init(
            translation: Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation? = nil,
            claimsTrueScenario: Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario? = nil,
            supportingRules: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningRule]? = nil,
            logicWarning: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning? = nil
        ) {
            self.translation = translation
            self.claimsTrueScenario = claimsTrueScenario
            self.supportingRules = supportingRules
            self.logicWarning = logicWarning
        }
    }
}

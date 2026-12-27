import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningSatisfiableFinding: Hashable, Sendable, JSON.Coded {
        public var translation: Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation?
        @Named("claimsTrueScenario")
        public var claimsTrueScenario: Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario?
        @Named("claimsFalseScenario")
        public var claimsFalseScenario: Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario?
        @Named("logicWarning")
        public var logicWarning: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning?

        public init(
            translation: Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation? = nil,
            claimsTrueScenario: Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario? = nil,
            claimsFalseScenario: Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario? = nil,
            logicWarning: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning? = nil
        ) {
            self.translation = translation
            self.claimsTrueScenario = claimsTrueScenario
            self.claimsFalseScenario = claimsFalseScenario
            self.logicWarning = logicWarning
        }
    }
}

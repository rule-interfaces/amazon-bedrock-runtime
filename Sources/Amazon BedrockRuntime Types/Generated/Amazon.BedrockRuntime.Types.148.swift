public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningScenario: Hashable, Sendable, JSON.Coded {
        public var statements: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]?

        public init(statements: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]? = nil) {
            self.statements = statements
        }
    }
}

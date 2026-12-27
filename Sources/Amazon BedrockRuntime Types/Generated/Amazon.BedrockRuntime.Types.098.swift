public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksPromptAttackResult: Hashable, Sendable, JSON.Coded {
        public var results: [Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry]

        public init(results: [Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry]) {
            self.results = results
        }
    }
}

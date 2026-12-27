public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningPolicyAssessment: Hashable, Sendable, JSON.Coded {
        public var findings: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningFinding]?

        public init(findings: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningFinding]? = nil) {
            self.findings = findings
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningRule: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        @Named("policyVersionArn")
        public var policyVersionArn: String?

        public init(identifier: String? = nil, policyVersionArn: String? = nil) {
            self.identifier = identifier
            self.policyVersionArn = policyVersionArn
        }
    }
}

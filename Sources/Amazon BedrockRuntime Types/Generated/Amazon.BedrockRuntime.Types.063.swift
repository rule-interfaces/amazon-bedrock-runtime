import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailSensitiveInformationPolicyAssessment: Hashable, Sendable, JSON.Coded {
        @Named("piiEntities")
        public var piiEntities: [Amazon.BedrockRuntime.GuardrailPiiEntityFilter]
        public var regexes: [Amazon.BedrockRuntime.GuardrailRegexFilter]

        public init(piiEntities: [Amazon.BedrockRuntime.GuardrailPiiEntityFilter], regexes: [Amazon.BedrockRuntime.GuardrailRegexFilter]) {
            self.piiEntities = piiEntities
            self.regexes = regexes
        }
    }
}

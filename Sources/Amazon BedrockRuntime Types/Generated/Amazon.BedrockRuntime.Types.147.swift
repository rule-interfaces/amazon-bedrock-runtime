import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningTranslation: Hashable, Sendable, JSON.Coded {
        public var premises: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]?
        public var claims: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]?
        @Named("untranslatedPremises")
        public var untranslatedPremises: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningInputTextReference]?
        @Named("untranslatedClaims")
        public var untranslatedClaims: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningInputTextReference]?
        public var confidence: Double?

        public init(
            premises: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]? = nil,
            claims: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]? = nil,
            untranslatedPremises: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningInputTextReference]? = nil,
            untranslatedClaims: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningInputTextReference]? = nil,
            confidence: Double? = nil
        ) {
            self.premises = premises
            self.claims = claims
            self.untranslatedPremises = untranslatedPremises
            self.untranslatedClaims = untranslatedClaims
            self.confidence = confidence
        }
    }
}

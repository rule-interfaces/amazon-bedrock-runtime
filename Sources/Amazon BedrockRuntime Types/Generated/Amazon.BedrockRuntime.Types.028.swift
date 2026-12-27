import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailUsage: Hashable, Sendable, JSON.Coded {
        @Named("topicPolicyUnits")
        public var topicPolicyUnits: Int32
        @Named("contentPolicyUnits")
        public var contentPolicyUnits: Int32
        @Named("wordPolicyUnits")
        public var wordPolicyUnits: Int32
        @Named("sensitiveInformationPolicyUnits")
        public var sensitiveInformationPolicyUnits: Int32
        @Named("sensitiveInformationPolicyFreeUnits")
        public var sensitiveInformationPolicyFreeUnits: Int32
        @Named("contextualGroundingPolicyUnits")
        public var contextualGroundingPolicyUnits: Int32
        @Named("contentPolicyImageUnits")
        public var contentPolicyImageUnits: Int32?
        @Named("automatedReasoningPolicyUnits")
        public var automatedReasoningPolicyUnits: Int32?
        @Named("automatedReasoningPolicies")
        public var automatedReasoningPolicies: Int32?

        public init(
            topicPolicyUnits: Int32,
            contentPolicyUnits: Int32,
            wordPolicyUnits: Int32,
            sensitiveInformationPolicyUnits: Int32,
            sensitiveInformationPolicyFreeUnits: Int32,
            contextualGroundingPolicyUnits: Int32,
            contentPolicyImageUnits: Int32? = nil,
            automatedReasoningPolicyUnits: Int32? = nil,
            automatedReasoningPolicies: Int32? = nil
        ) {
            self.topicPolicyUnits = topicPolicyUnits
            self.contentPolicyUnits = contentPolicyUnits
            self.wordPolicyUnits = wordPolicyUnits
            self.sensitiveInformationPolicyUnits = sensitiveInformationPolicyUnits
            self.sensitiveInformationPolicyFreeUnits = sensitiveInformationPolicyFreeUnits
            self.contextualGroundingPolicyUnits = contextualGroundingPolicyUnits
            self.contentPolicyImageUnits = contentPolicyImageUnits
            self.automatedReasoningPolicyUnits = automatedReasoningPolicyUnits
            self.automatedReasoningPolicies = automatedReasoningPolicies
        }
    }
}

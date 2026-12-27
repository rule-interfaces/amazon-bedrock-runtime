import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAssessment: Hashable, Sendable, JSON.Coded {
        @Named("topicPolicy")
        public var topicPolicy: Amazon.BedrockRuntime.GuardrailTopicPolicyAssessment?
        @Named("contentPolicy")
        public var contentPolicy: Amazon.BedrockRuntime.GuardrailContentPolicyAssessment?
        @Named("wordPolicy")
        public var wordPolicy: Amazon.BedrockRuntime.GuardrailWordPolicyAssessment?
        @Named("sensitiveInformationPolicy")
        public var sensitiveInformationPolicy: Amazon.BedrockRuntime.GuardrailSensitiveInformationPolicyAssessment?
        @Named("contextualGroundingPolicy")
        public var contextualGroundingPolicy: Amazon.BedrockRuntime.GuardrailContextualGroundingPolicyAssessment?
        @Named("automatedReasoningPolicy")
        public var automatedReasoningPolicy: Amazon.BedrockRuntime.GuardrailAutomatedReasoningPolicyAssessment?
        @Named("invocationMetrics")
        public var invocationMetrics: Amazon.BedrockRuntime.GuardrailInvocationMetrics?
        @Named("appliedGuardrailDetails")
        public var appliedGuardrailDetails: Amazon.BedrockRuntime.AppliedGuardrailDetails?

        public init(
            topicPolicy: Amazon.BedrockRuntime.GuardrailTopicPolicyAssessment? = nil,
            contentPolicy: Amazon.BedrockRuntime.GuardrailContentPolicyAssessment? = nil,
            wordPolicy: Amazon.BedrockRuntime.GuardrailWordPolicyAssessment? = nil,
            sensitiveInformationPolicy: Amazon.BedrockRuntime.GuardrailSensitiveInformationPolicyAssessment? = nil,
            contextualGroundingPolicy: Amazon.BedrockRuntime.GuardrailContextualGroundingPolicyAssessment? = nil,
            automatedReasoningPolicy: Amazon.BedrockRuntime.GuardrailAutomatedReasoningPolicyAssessment? = nil,
            invocationMetrics: Amazon.BedrockRuntime.GuardrailInvocationMetrics? = nil,
            appliedGuardrailDetails: Amazon.BedrockRuntime.AppliedGuardrailDetails? = nil
        ) {
            self.topicPolicy = topicPolicy
            self.contentPolicy = contentPolicy
            self.wordPolicy = wordPolicy
            self.sensitiveInformationPolicy = sensitiveInformationPolicy
            self.contextualGroundingPolicy = contextualGroundingPolicy
            self.automatedReasoningPolicy = automatedReasoningPolicy
            self.invocationMetrics = invocationMetrics
            self.appliedGuardrailDetails = appliedGuardrailDetails
        }
    }
}

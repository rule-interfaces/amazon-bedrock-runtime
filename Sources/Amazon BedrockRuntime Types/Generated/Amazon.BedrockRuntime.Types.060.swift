public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailTopicPolicyAssessment: Hashable, Sendable, JSON.Coded {
        public var topics: [Amazon.BedrockRuntime.GuardrailTopic]

        public init(topics: [Amazon.BedrockRuntime.GuardrailTopic]) {
            self.topics = topics
        }
    }
}

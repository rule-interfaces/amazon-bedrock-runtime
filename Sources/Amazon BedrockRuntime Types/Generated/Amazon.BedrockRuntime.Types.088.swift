import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailTraceAssessment: Hashable, Sendable, JSON.Coded {
        @Named("modelOutput")
        public var modelOutput: [String]?
        @Named("inputAssessment")
        public var inputAssessment: [String: Amazon.BedrockRuntime.GuardrailAssessment]?
        @Named("outputAssessments")
        public var outputAssessments: [String: [Amazon.BedrockRuntime.GuardrailAssessment]]?
        @Named("actionReason")
        public var actionReason: String?

        public init(
            modelOutput: [String]? = nil,
            inputAssessment: [String: Amazon.BedrockRuntime.GuardrailAssessment]? = nil,
            outputAssessments: [String: [Amazon.BedrockRuntime.GuardrailAssessment]]? = nil,
            actionReason: String? = nil
        ) {
            self.modelOutput = modelOutput
            self.inputAssessment = inputAssessment
            self.outputAssessments = outputAssessments
            self.actionReason = actionReason
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConverseStreamTrace: Hashable, Sendable, JSON.Coded {
        public var guardrail: Amazon.BedrockRuntime.GuardrailTraceAssessment?
        @Named("promptRouter")
        public var promptRouter: Amazon.BedrockRuntime.PromptRouterTrace?

        public init(guardrail: Amazon.BedrockRuntime.GuardrailTraceAssessment? = nil, promptRouter: Amazon.BedrockRuntime.PromptRouterTrace? = nil) {
            self.guardrail = guardrail
            self.promptRouter = promptRouter
        }
    }
}

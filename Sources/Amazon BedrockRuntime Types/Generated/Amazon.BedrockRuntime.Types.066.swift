import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailInvocationMetrics: Hashable, Sendable, JSON.Coded {
        @Named("guardrailProcessingLatency")
        public var guardrailProcessingLatency: Int64?
        public var usage: Amazon.BedrockRuntime.GuardrailUsage?
        @Named("guardrailCoverage")
        public var guardrailCoverage: Amazon.BedrockRuntime.GuardrailCoverage?

        public init(guardrailProcessingLatency: Int64? = nil, usage: Amazon.BedrockRuntime.GuardrailUsage? = nil, guardrailCoverage: Amazon.BedrockRuntime.GuardrailCoverage? = nil) {
            self.guardrailProcessingLatency = guardrailProcessingLatency
            self.usage = usage
            self.guardrailCoverage = guardrailCoverage
        }
    }
}

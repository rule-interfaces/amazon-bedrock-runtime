import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConverseStreamMetadataEvent: Hashable, Sendable, JSON.Coded {
        public var usage: Amazon.BedrockRuntime.TokenUsage
        public var metrics: Amazon.BedrockRuntime.ConverseStreamMetrics
        public var trace: Amazon.BedrockRuntime.ConverseStreamTrace?
        @Named("performanceConfig")
        public var performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration?
        @Named("serviceTier")
        public var serviceTier: Amazon.BedrockRuntime.ServiceTier?

        public init(
            usage: Amazon.BedrockRuntime.TokenUsage,
            metrics: Amazon.BedrockRuntime.ConverseStreamMetrics,
            trace: Amazon.BedrockRuntime.ConverseStreamTrace? = nil,
            performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration? = nil,
            serviceTier: Amazon.BedrockRuntime.ServiceTier? = nil
        ) {
            self.usage = usage
            self.metrics = metrics
            self.trace = trace
            self.performanceConfig = performanceConfig
            self.serviceTier = serviceTier
        }
    }
}

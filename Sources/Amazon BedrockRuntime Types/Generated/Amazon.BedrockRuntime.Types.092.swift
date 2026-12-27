import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConverseStreamMetrics: Hashable, Sendable, JSON.Coded {
        @Named("latencyMs")
        public var latencyMs: Int64

        public init(latencyMs: Int64) {
            self.latencyMs = latencyMs
        }
    }
}

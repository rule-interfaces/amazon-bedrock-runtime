public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceConfiguration: Hashable, Sendable, JSON.Coded {
        public var latency: Amazon.BedrockRuntime.PerformanceConfiguration.Latency?

        public init(latency: Amazon.BedrockRuntime.PerformanceConfiguration.Latency? = nil) {
            self.latency = latency
        }
    }
}

extension Amazon.BedrockRuntime.PerformanceConfiguration.Latency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "optimized": .optimized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .optimized: "optimized"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.PerformanceConfiguration {
    public enum Latency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case optimized
        case other(String)
    }
}

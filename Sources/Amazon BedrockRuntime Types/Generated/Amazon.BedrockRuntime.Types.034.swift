public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePointBlock: Hashable, Sendable, JSON.Coded {
        public let type: Amazon.BedrockRuntime.CachePointBlock.TypeValue
        public var ttl: Amazon.BedrockRuntime.CachePointBlock.Ttl?

        public init(ttl: Amazon.BedrockRuntime.CachePointBlock.Ttl? = nil) {
            self.ttl = ttl
            self.type = .`default`
        }

        private init(type: Amazon.BedrockRuntime.CachePointBlock.TypeValue, ttl: Amazon.BedrockRuntime.CachePointBlock.Ttl?) {
            self.type = type
            self.ttl = ttl
        }
    }
}

extension Amazon.BedrockRuntime.CachePointBlock.TypeValue {
    public var description: String { rawValue }
}

extension Amazon.BedrockRuntime.CachePointBlock.Ttl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "5m": ._5M
            case "1h": ._1H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._5M: "5m"
        case ._1H: "1h"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.CachePointBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Amazon.BedrockRuntime.CachePointBlock {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _5M
        case _1H
        case other(String)
    }
}

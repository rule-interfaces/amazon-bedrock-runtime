import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheDetail: Hashable, Sendable, JSON.Coded {
        public var ttl: Amazon.BedrockRuntime.CacheDetail.Ttl
        @Named("inputTokens")
        public var inputTokens: Int32

        public init(ttl: Amazon.BedrockRuntime.CacheDetail.Ttl, inputTokens: Int32) {
            self.ttl = ttl
            self.inputTokens = inputTokens
        }
    }
}

extension Amazon.BedrockRuntime.CacheDetail.Ttl {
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

extension Amazon.BedrockRuntime.CacheDetail {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _5M
        case _1H
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceTier: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.BedrockRuntime.ServiceTier.TypeValue

        public init(type: Amazon.BedrockRuntime.ServiceTier.TypeValue) {
            self.type = type
        }
    }
}

extension Amazon.BedrockRuntime.ServiceTier.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "priority": .priority
            case "default": .`default`
            case "flex": .flex
            case "reserved": .reserved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .priority: "priority"
        case .`default`: "default"
        case .flex: "flex"
        case .reserved: "reserved"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.ServiceTier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case priority
        case `default`
        case flex
        case reserved
        case other(String)
    }
}

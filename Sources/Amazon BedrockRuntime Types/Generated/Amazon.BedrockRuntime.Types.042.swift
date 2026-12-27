public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageStartEvent: Hashable, Sendable, JSON.Coded {
        public var role: Amazon.BedrockRuntime.MessageStartEvent.Role

        public init(role: Amazon.BedrockRuntime.MessageStartEvent.Role) {
            self.role = role
        }
    }
}

extension Amazon.BedrockRuntime.MessageStartEvent.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.MessageStartEvent {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case other(String)
    }
}

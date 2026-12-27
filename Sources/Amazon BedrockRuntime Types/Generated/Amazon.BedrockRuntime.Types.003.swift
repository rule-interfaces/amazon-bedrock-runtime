public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var role: Amazon.BedrockRuntime.Message.Role
        public var content: [Amazon.BedrockRuntime.ContentBlock]

        public init(role: Amazon.BedrockRuntime.Message.Role, content: [Amazon.BedrockRuntime.ContentBlock]) {
            self.role = role
            self.content = content
        }
    }
}

extension Amazon.BedrockRuntime.Message.Role {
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

extension Amazon.BedrockRuntime.Message {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case other(String)
    }
}

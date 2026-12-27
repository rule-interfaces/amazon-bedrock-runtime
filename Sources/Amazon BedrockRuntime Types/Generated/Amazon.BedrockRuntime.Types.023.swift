public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksMessage: Hashable, Sendable, JSON.Coded {
        public var role: Amazon.BedrockRuntime.GuardrailChecksMessage.Role
        public var content: [Amazon.BedrockRuntime.GuardrailChecksContentBlock]

        public init(role: Amazon.BedrockRuntime.GuardrailChecksMessage.Role, content: [Amazon.BedrockRuntime.GuardrailChecksContentBlock]) {
            self.role = role
            self.content = content
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksMessage.Role {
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

extension Amazon.BedrockRuntime.GuardrailChecksMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailTopic: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Amazon.BedrockRuntime.GuardrailTopic.TypeValue
        public var action: Amazon.BedrockRuntime.GuardrailTopic.Action
        public var detected: Bool?

        public init(name: String, action: Amazon.BedrockRuntime.GuardrailTopic.Action, detected: Bool? = nil) {
            self.name = name
            self.action = action
            self.detected = detected
            self.type = .deny
        }

        private init(name: String, type: Amazon.BedrockRuntime.GuardrailTopic.TypeValue, action: Amazon.BedrockRuntime.GuardrailTopic.Action, detected: Bool?) {
            self.name = name
            self.type = type
            self.action = action
            self.detected = detected
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailTopic.TypeValue {
    public var description: String { rawValue }
}

extension Amazon.BedrockRuntime.GuardrailTopic.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailTopic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deny = "DENY"
    }
}

extension Amazon.BedrockRuntime.GuardrailTopic {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case none
        case other(String)
    }
}

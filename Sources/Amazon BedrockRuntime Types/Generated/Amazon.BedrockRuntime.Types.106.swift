public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailManagedWord: Hashable, Sendable, JSON.Coded {
        public var match: String
        public let type: Amazon.BedrockRuntime.GuardrailManagedWord.TypeValue
        public var action: Amazon.BedrockRuntime.GuardrailManagedWord.Action
        public var detected: Bool?

        public init(match: String, action: Amazon.BedrockRuntime.GuardrailManagedWord.Action, detected: Bool? = nil) {
            self.match = match
            self.action = action
            self.detected = detected
            self.type = .profanity
        }

        private init(match: String, type: Amazon.BedrockRuntime.GuardrailManagedWord.TypeValue, action: Amazon.BedrockRuntime.GuardrailManagedWord.Action, detected: Bool?) {
            self.match = match
            self.type = type
            self.action = action
            self.detected = detected
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailManagedWord.TypeValue {
    public var description: String { rawValue }
}

extension Amazon.BedrockRuntime.GuardrailManagedWord.Action {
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

extension Amazon.BedrockRuntime.GuardrailManagedWord {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case profanity = "PROFANITY"
    }
}

extension Amazon.BedrockRuntime.GuardrailManagedWord {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case none
        case other(String)
    }
}

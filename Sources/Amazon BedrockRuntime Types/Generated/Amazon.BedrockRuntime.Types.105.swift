public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailCustomWord: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var action: Amazon.BedrockRuntime.GuardrailCustomWord.Action
        public var detected: Bool?

        public init(match: String, action: Amazon.BedrockRuntime.GuardrailCustomWord.Action, detected: Bool? = nil) {
            self.match = match
            self.action = action
            self.detected = detected
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailCustomWord.Action {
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

extension Amazon.BedrockRuntime.GuardrailCustomWord {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case none
        case other(String)
    }
}

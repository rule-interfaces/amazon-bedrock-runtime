public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailRegexFilter: Hashable, Sendable, JSON.Coded {
        public var action: Amazon.BedrockRuntime.GuardrailRegexFilter.Action
        public var name: String?
        public var match: String?
        public var regex: String?
        public var detected: Bool?

        public init(action: Amazon.BedrockRuntime.GuardrailRegexFilter.Action, name: String? = nil, match: String? = nil, regex: String? = nil, detected: Bool? = nil) {
            self.action = action
            self.name = name
            self.match = match
            self.regex = regex
            self.detected = detected
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailRegexFilter.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANONYMIZED": .anonymized
            case "BLOCKED": .blocked
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anonymized: "ANONYMIZED"
        case .blocked: "BLOCKED"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailRegexFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anonymized
        case blocked
        case none
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailContentFilter: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.BedrockRuntime.GuardrailContentFilter.TypeValue
        public var confidence: Amazon.BedrockRuntime.GuardrailContentFilter.Confidence
        public var action: Amazon.BedrockRuntime.GuardrailContentFilter.Action
        @Named("filterStrength")
        public var filterStrength: Amazon.BedrockRuntime.GuardrailContentFilter.FilterStrength?
        public var detected: Bool?

        public init(
            type: Amazon.BedrockRuntime.GuardrailContentFilter.TypeValue,
            confidence: Amazon.BedrockRuntime.GuardrailContentFilter.Confidence,
            action: Amazon.BedrockRuntime.GuardrailContentFilter.Action,
            filterStrength: Amazon.BedrockRuntime.GuardrailContentFilter.FilterStrength? = nil,
            detected: Bool? = nil
        ) {
            self.type = type
            self.confidence = confidence
            self.action = action
            self.filterStrength = filterStrength
            self.detected = detected
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailContentFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSULTS": .insults
            case "HATE": .hate
            case "SEXUAL": .sexual
            case "VIOLENCE": .violence
            case "MISCONDUCT": .misconduct
            case "PROMPT_ATTACK": .promptAttack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .insults: "INSULTS"
        case .hate: "HATE"
        case .sexual: "SEXUAL"
        case .violence: "VIOLENCE"
        case .misconduct: "MISCONDUCT"
        case .promptAttack: "PROMPT_ATTACK"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailContentFilter.Confidence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailContentFilter.FilterStrength {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailContentFilter.Action {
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

extension Amazon.BedrockRuntime.GuardrailContentFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case insults
        case hate
        case sexual
        case violence
        case misconduct
        case promptAttack
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailContentFilter {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailContentFilter {
    public enum FilterStrength: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailContentFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case none
        case other(String)
    }
}

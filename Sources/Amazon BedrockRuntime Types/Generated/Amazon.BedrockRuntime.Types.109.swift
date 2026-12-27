public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailContextualGroundingFilter: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.TypeValue
        public var threshold: Double
        public var score: Double
        public var action: Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.Action
        public var detected: Bool?

        public init(
            type: Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.TypeValue,
            threshold: Double,
            score: Double,
            action: Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.Action,
            detected: Bool? = nil
        ) {
            self.type = type
            self.threshold = threshold
            self.score = score
            self.action = action
            self.detected = detected
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUNDING": .grounding
            case "RELEVANCE": .relevance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grounding: "GROUNDING"
        case .relevance: "RELEVANCE"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.Action {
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

extension Amazon.BedrockRuntime.GuardrailContextualGroundingFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grounding
        case relevance
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailContextualGroundingFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case none
        case other(String)
    }
}

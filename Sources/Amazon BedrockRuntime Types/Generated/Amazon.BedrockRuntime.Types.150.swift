public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningLogicWarning: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning.TypeValue?
        public var premises: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]?
        public var claims: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]?

        public init(
            type: Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning.TypeValue? = nil,
            premises: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]? = nil,
            claims: [Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement]? = nil
        ) {
            self.type = type
            self.premises = premises
            self.claims = claims
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALWAYS_FALSE": .alwaysFalse
            case "ALWAYS_TRUE": .alwaysTrue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alwaysFalse: "ALWAYS_FALSE"
        case .alwaysTrue: "ALWAYS_TRUE"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alwaysFalse
        case alwaysTrue
        case other(String)
    }
}

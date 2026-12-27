import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksContentFilterResultEntry: Hashable, Sendable, JSON.Coded {
        public var category: Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry.Category
        @Named("severityScore")
        public var severityScore: Double

        public init(category: Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry.Category, severityScore: Double) {
            self.category = category
            self.severityScore = severityScore
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VIOLENCE": .violence
            case "HATE": .hate
            case "SEXUAL": .sexual
            case "MISCONDUCT": .misconduct
            case "INSULTS": .insults
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .violence: "VIOLENCE"
        case .hate: "HATE"
        case .sexual: "SEXUAL"
        case .misconduct: "MISCONDUCT"
        case .insults: "INSULTS"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case violence
        case hate
        case sexual
        case misconduct
        case insults
        case other(String)
    }
}

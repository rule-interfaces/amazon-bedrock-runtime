public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksContentFilterCategoryConfig: Hashable, Sendable, JSON.Coded {
        public var category: Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig.Category

        public init(category: Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig.Category) {
            self.category = category
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig.Category {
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

extension Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case violence
        case hate
        case sexual
        case misconduct
        case insults
        case other(String)
    }
}

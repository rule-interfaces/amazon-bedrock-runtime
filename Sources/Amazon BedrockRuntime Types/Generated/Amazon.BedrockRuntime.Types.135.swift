import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksPromptAttackResultEntry: Hashable, Sendable, JSON.Coded {
        public var category: Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry.Category
        @Named("severityScore")
        public var severityScore: Double

        public init(category: Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry.Category, severityScore: Double) {
            self.category = category
            self.severityScore = severityScore
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JAILBREAK": .jailbreak
            case "PROMPT_INJECTION": .promptInjection
            case "PROMPT_LEAKAGE": .promptLeakage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jailbreak: "JAILBREAK"
        case .promptInjection: "PROMPT_INJECTION"
        case .promptLeakage: "PROMPT_LEAKAGE"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jailbreak
        case promptInjection
        case promptLeakage
        case other(String)
    }
}

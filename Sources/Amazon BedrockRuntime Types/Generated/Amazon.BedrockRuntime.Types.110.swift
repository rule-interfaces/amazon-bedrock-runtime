public import JSON

extension Amazon.BedrockRuntime {
    public enum GuardrailAutomatedReasoningFinding: Hashable, Sendable, JSON.Coded {
        indirect case valid(Amazon.BedrockRuntime.GuardrailAutomatedReasoningValidFinding)
        indirect case invalid(Amazon.BedrockRuntime.GuardrailAutomatedReasoningInvalidFinding)
        indirect case satisfiable(Amazon.BedrockRuntime.GuardrailAutomatedReasoningSatisfiableFinding)
        indirect case impossible(Amazon.BedrockRuntime.GuardrailAutomatedReasoningImpossibleFinding)
        indirect case translationAmbiguous(Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslationAmbiguousFinding)
        indirect case tooComplex(JSON)
        indirect case noTranslations(JSON)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.GuardrailAutomatedReasoningFinding {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["valid"]) { return .valid(try Amazon.BedrockRuntime.GuardrailAutomatedReasoningValidFinding.coder.parse(json: json["valid"])) }
                if Amazon.BedrockRuntime.has(json, ["invalid"]) { return .invalid(try Amazon.BedrockRuntime.GuardrailAutomatedReasoningInvalidFinding.coder.parse(json: json["invalid"])) }
                if Amazon.BedrockRuntime.has(json, ["satisfiable"]) {
                    return .satisfiable(try Amazon.BedrockRuntime.GuardrailAutomatedReasoningSatisfiableFinding.coder.parse(json: json["satisfiable"]))
                }
                if Amazon.BedrockRuntime.has(json, ["impossible"]) { return .impossible(try Amazon.BedrockRuntime.GuardrailAutomatedReasoningImpossibleFinding.coder.parse(json: json["impossible"])) }
                if Amazon.BedrockRuntime.has(json, ["translationAmbiguous"]) {
                    return .translationAmbiguous(try Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslationAmbiguousFinding.coder.parse(json: json["translationAmbiguous"]))
                }
                if Amazon.BedrockRuntime.has(json, ["tooComplex"]) { return .tooComplex(try JSON.coder.parse(json: json["tooComplex"])) }
                if Amazon.BedrockRuntime.has(json, ["noTranslations"]) { return .noTranslations(try JSON.coder.parse(json: json["noTranslations"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .valid(let value): .object([("valid", try Amazon.BedrockRuntime.GuardrailAutomatedReasoningValidFinding.coder.json(value))])
                case .invalid(let value): .object([("invalid", try Amazon.BedrockRuntime.GuardrailAutomatedReasoningInvalidFinding.coder.json(value))])
                case .satisfiable(let value): .object([("satisfiable", try Amazon.BedrockRuntime.GuardrailAutomatedReasoningSatisfiableFinding.coder.json(value))])
                case .impossible(let value): .object([("impossible", try Amazon.BedrockRuntime.GuardrailAutomatedReasoningImpossibleFinding.coder.json(value))])
                case .translationAmbiguous(let value): .object([("translationAmbiguous", try Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslationAmbiguousFinding.coder.json(value))])
                case .tooComplex(let value): .object([("tooComplex", try JSON.coder.json(value))])
                case .noTranslations(let value): .object([("noTranslations", try JSON.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

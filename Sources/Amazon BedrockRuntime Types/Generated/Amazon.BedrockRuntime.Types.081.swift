public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailConverseTextBlock: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var qualifiers: [Amazon.BedrockRuntime.GuardrailConverseTextBlock.Qualifiers]?

        public init(text: String, qualifiers: [Amazon.BedrockRuntime.GuardrailConverseTextBlock.Qualifiers]? = nil) {
            self.text = text
            self.qualifiers = qualifiers
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailConverseTextBlock.Qualifiers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grounding_source": .groundingSource
            case "query": .query
            case "guard_content": .guardContent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groundingSource: "grounding_source"
        case .query: "query"
        case .guardContent: "guard_content"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailConverseTextBlock {
    public enum Qualifiers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groundingSource
        case query
        case guardContent
        case other(String)
    }
}

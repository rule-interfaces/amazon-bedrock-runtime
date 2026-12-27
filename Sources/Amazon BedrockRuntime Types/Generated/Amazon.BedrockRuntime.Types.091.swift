public import JSON

extension Amazon.BedrockRuntime {
    public enum ContentBlockDelta: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case toolUse(Amazon.BedrockRuntime.ToolUseBlockDelta)
        indirect case toolResult([Amazon.BedrockRuntime.ToolResultBlockDelta])
        indirect case reasoningContent(Amazon.BedrockRuntime.ReasoningContentBlockDelta)
        indirect case citation(Amazon.BedrockRuntime.CitationsDelta)
        indirect case image(Amazon.BedrockRuntime.ImageBlockDelta)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ContentBlockDelta {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try String.coder.parse(json: json["text"])) }
                if Amazon.BedrockRuntime.has(json, ["toolUse"]) { return .toolUse(try Amazon.BedrockRuntime.ToolUseBlockDelta.coder.parse(json: json["toolUse"])) }
                if Amazon.BedrockRuntime.has(json, ["toolResult"]) { return .toolResult(try JSON.Array(Amazon.BedrockRuntime.ToolResultBlockDelta.coder).parse(json: json["toolResult"])) }
                if Amazon.BedrockRuntime.has(json, ["reasoningContent"]) { return .reasoningContent(try Amazon.BedrockRuntime.ReasoningContentBlockDelta.coder.parse(json: json["reasoningContent"])) }
                if Amazon.BedrockRuntime.has(json, ["citation"]) { return .citation(try Amazon.BedrockRuntime.CitationsDelta.coder.parse(json: json["citation"])) }
                if Amazon.BedrockRuntime.has(json, ["image"]) { return .image(try Amazon.BedrockRuntime.ImageBlockDelta.coder.parse(json: json["image"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): .object([("text", try String.coder.json(value))])
                case .toolUse(let value): .object([("toolUse", try Amazon.BedrockRuntime.ToolUseBlockDelta.coder.json(value))])
                case .toolResult(let value): .object([("toolResult", try JSON.Array(Amazon.BedrockRuntime.ToolResultBlockDelta.coder).json(value))])
                case .reasoningContent(let value): .object([("reasoningContent", try Amazon.BedrockRuntime.ReasoningContentBlockDelta.coder.json(value))])
                case .citation(let value): .object([("citation", try Amazon.BedrockRuntime.CitationsDelta.coder.json(value))])
                case .image(let value): .object([("image", try Amazon.BedrockRuntime.ImageBlockDelta.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.BedrockRuntime.ContentBlockDelta: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        switch self {
        case .text(let value): Swift.Mirror(self, children: ["text": value as Any], displayStyle: .enum)
        case .toolUse(let value): Swift.Mirror(self, children: ["toolUse": value as Any], displayStyle: .enum)
        case .toolResult(let value): Swift.Mirror(self, children: ["toolResult": value as Any], displayStyle: .enum)
        case .reasoningContent: Swift.Mirror(self, children: ["reasoningContent": "hidden"], displayStyle: .enum)
        case .citation(let value): Swift.Mirror(self, children: ["citation": value as Any], displayStyle: .enum)
        case .image(let value): Swift.Mirror(self, children: ["image": value as Any], displayStyle: .enum)
        case .other: Swift.Mirror(self, children: ["other": "hidden"], displayStyle: .enum)
        }
    }
}

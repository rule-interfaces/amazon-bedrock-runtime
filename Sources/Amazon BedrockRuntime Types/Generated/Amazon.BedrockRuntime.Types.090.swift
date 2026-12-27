public import JSON

extension Amazon.BedrockRuntime {
    public enum ContentBlockStart: Hashable, Sendable, JSON.Coded {
        indirect case toolUse(Amazon.BedrockRuntime.ToolUseBlockStart)
        indirect case toolResult(Amazon.BedrockRuntime.ToolResultBlockStart)
        indirect case image(Amazon.BedrockRuntime.ImageBlockStart)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ContentBlockStart {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["toolUse"]) { return .toolUse(try Amazon.BedrockRuntime.ToolUseBlockStart.coder.parse(json: json["toolUse"])) }
                if Amazon.BedrockRuntime.has(json, ["toolResult"]) { return .toolResult(try Amazon.BedrockRuntime.ToolResultBlockStart.coder.parse(json: json["toolResult"])) }
                if Amazon.BedrockRuntime.has(json, ["image"]) { return .image(try Amazon.BedrockRuntime.ImageBlockStart.coder.parse(json: json["image"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolUse(let value): .object([("toolUse", try Amazon.BedrockRuntime.ToolUseBlockStart.coder.json(value))])
                case .toolResult(let value): .object([("toolResult", try Amazon.BedrockRuntime.ToolResultBlockStart.coder.json(value))])
                case .image(let value): .object([("image", try Amazon.BedrockRuntime.ImageBlockStart.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

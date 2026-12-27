public import JSON

extension Amazon.BedrockRuntime {
    public enum ContentBlock: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case image(Amazon.BedrockRuntime.ImageBlock)
        indirect case document(Amazon.BedrockRuntime.DocumentBlock)
        indirect case video(Amazon.BedrockRuntime.VideoBlock)
        indirect case audio(Amazon.BedrockRuntime.AudioBlock)
        indirect case toolUse(Amazon.BedrockRuntime.ToolUseBlock)
        indirect case toolResult(Amazon.BedrockRuntime.ToolResultBlock)
        indirect case guardContent(Amazon.BedrockRuntime.GuardrailConverseContentBlock)
        indirect case cachePoint(Amazon.BedrockRuntime.CachePointBlock)
        indirect case reasoningContent(Amazon.BedrockRuntime.ReasoningContentBlock)
        indirect case citationsContent(Amazon.BedrockRuntime.CitationsContentBlock)
        indirect case searchResult(Amazon.BedrockRuntime.SearchResultBlock)
        indirect case toolAddition(Amazon.BedrockRuntime.ToolAdditionBlock)
        indirect case toolRemoval(Amazon.BedrockRuntime.ToolRemovalBlock)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ContentBlock {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try String.coder.parse(json: json["text"])) }
                if Amazon.BedrockRuntime.has(json, ["image"]) { return .image(try Amazon.BedrockRuntime.ImageBlock.coder.parse(json: json["image"])) }
                if Amazon.BedrockRuntime.has(json, ["document"]) { return .document(try Amazon.BedrockRuntime.DocumentBlock.coder.parse(json: json["document"])) }
                if Amazon.BedrockRuntime.has(json, ["video"]) { return .video(try Amazon.BedrockRuntime.VideoBlock.coder.parse(json: json["video"])) }
                if Amazon.BedrockRuntime.has(json, ["audio"]) { return .audio(try Amazon.BedrockRuntime.AudioBlock.coder.parse(json: json["audio"])) }
                if Amazon.BedrockRuntime.has(json, ["toolUse"]) { return .toolUse(try Amazon.BedrockRuntime.ToolUseBlock.coder.parse(json: json["toolUse"])) }
                if Amazon.BedrockRuntime.has(json, ["toolResult"]) { return .toolResult(try Amazon.BedrockRuntime.ToolResultBlock.coder.parse(json: json["toolResult"])) }
                if Amazon.BedrockRuntime.has(json, ["guardContent"]) { return .guardContent(try Amazon.BedrockRuntime.GuardrailConverseContentBlock.coder.parse(json: json["guardContent"])) }
                if Amazon.BedrockRuntime.has(json, ["cachePoint"]) { return .cachePoint(try Amazon.BedrockRuntime.CachePointBlock.coder.parse(json: json["cachePoint"])) }
                if Amazon.BedrockRuntime.has(json, ["reasoningContent"]) { return .reasoningContent(try Amazon.BedrockRuntime.ReasoningContentBlock.coder.parse(json: json["reasoningContent"])) }
                if Amazon.BedrockRuntime.has(json, ["citationsContent"]) { return .citationsContent(try Amazon.BedrockRuntime.CitationsContentBlock.coder.parse(json: json["citationsContent"])) }
                if Amazon.BedrockRuntime.has(json, ["searchResult"]) { return .searchResult(try Amazon.BedrockRuntime.SearchResultBlock.coder.parse(json: json["searchResult"])) }
                if Amazon.BedrockRuntime.has(json, ["toolAddition"]) { return .toolAddition(try Amazon.BedrockRuntime.ToolAdditionBlock.coder.parse(json: json["toolAddition"])) }
                if Amazon.BedrockRuntime.has(json, ["toolRemoval"]) { return .toolRemoval(try Amazon.BedrockRuntime.ToolRemovalBlock.coder.parse(json: json["toolRemoval"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): .object([("text", try String.coder.json(value))])
                case .image(let value): .object([("image", try Amazon.BedrockRuntime.ImageBlock.coder.json(value))])
                case .document(let value): .object([("document", try Amazon.BedrockRuntime.DocumentBlock.coder.json(value))])
                case .video(let value): .object([("video", try Amazon.BedrockRuntime.VideoBlock.coder.json(value))])
                case .audio(let value): .object([("audio", try Amazon.BedrockRuntime.AudioBlock.coder.json(value))])
                case .toolUse(let value): .object([("toolUse", try Amazon.BedrockRuntime.ToolUseBlock.coder.json(value))])
                case .toolResult(let value): .object([("toolResult", try Amazon.BedrockRuntime.ToolResultBlock.coder.json(value))])
                case .guardContent(let value): .object([("guardContent", try Amazon.BedrockRuntime.GuardrailConverseContentBlock.coder.json(value))])
                case .cachePoint(let value): .object([("cachePoint", try Amazon.BedrockRuntime.CachePointBlock.coder.json(value))])
                case .reasoningContent(let value): .object([("reasoningContent", try Amazon.BedrockRuntime.ReasoningContentBlock.coder.json(value))])
                case .citationsContent(let value): .object([("citationsContent", try Amazon.BedrockRuntime.CitationsContentBlock.coder.json(value))])
                case .searchResult(let value): .object([("searchResult", try Amazon.BedrockRuntime.SearchResultBlock.coder.json(value))])
                case .toolAddition(let value): .object([("toolAddition", try Amazon.BedrockRuntime.ToolAdditionBlock.coder.json(value))])
                case .toolRemoval(let value): .object([("toolRemoval", try Amazon.BedrockRuntime.ToolRemovalBlock.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.BedrockRuntime.ContentBlock: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        switch self {
        case .text(let value): Swift.Mirror(self, children: ["text": value as Any], displayStyle: .enum)
        case .image(let value): Swift.Mirror(self, children: ["image": value as Any], displayStyle: .enum)
        case .document(let value): Swift.Mirror(self, children: ["document": value as Any], displayStyle: .enum)
        case .video(let value): Swift.Mirror(self, children: ["video": value as Any], displayStyle: .enum)
        case .audio(let value): Swift.Mirror(self, children: ["audio": value as Any], displayStyle: .enum)
        case .toolUse(let value): Swift.Mirror(self, children: ["toolUse": value as Any], displayStyle: .enum)
        case .toolResult(let value): Swift.Mirror(self, children: ["toolResult": value as Any], displayStyle: .enum)
        case .guardContent(let value): Swift.Mirror(self, children: ["guardContent": value as Any], displayStyle: .enum)
        case .cachePoint(let value): Swift.Mirror(self, children: ["cachePoint": value as Any], displayStyle: .enum)
        case .reasoningContent: Swift.Mirror(self, children: ["reasoningContent": "hidden"], displayStyle: .enum)
        case .citationsContent(let value): Swift.Mirror(self, children: ["citationsContent": value as Any], displayStyle: .enum)
        case .searchResult(let value): Swift.Mirror(self, children: ["searchResult": value as Any], displayStyle: .enum)
        case .toolAddition(let value): Swift.Mirror(self, children: ["toolAddition": value as Any], displayStyle: .enum)
        case .toolRemoval(let value): Swift.Mirror(self, children: ["toolRemoval": value as Any], displayStyle: .enum)
        case .other: Swift.Mirror(self, children: ["other": "hidden"], displayStyle: .enum)
        }
    }
}

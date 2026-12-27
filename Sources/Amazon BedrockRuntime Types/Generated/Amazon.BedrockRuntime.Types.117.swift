public import JSON

extension Amazon.BedrockRuntime {
    public enum ToolResultContentBlock: Hashable, Sendable, JSON.Coded {
        indirect case json(JSON)
        indirect case text(String)
        indirect case image(Amazon.BedrockRuntime.ImageBlock)
        indirect case document(Amazon.BedrockRuntime.DocumentBlock)
        indirect case video(Amazon.BedrockRuntime.VideoBlock)
        indirect case searchResult(Amazon.BedrockRuntime.SearchResultBlock)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ToolResultContentBlock {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["json"]) { return .json(try JSON.coder.parse(json: json["json"])) }
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try String.coder.parse(json: json["text"])) }
                if Amazon.BedrockRuntime.has(json, ["image"]) { return .image(try Amazon.BedrockRuntime.ImageBlock.coder.parse(json: json["image"])) }
                if Amazon.BedrockRuntime.has(json, ["document"]) { return .document(try Amazon.BedrockRuntime.DocumentBlock.coder.parse(json: json["document"])) }
                if Amazon.BedrockRuntime.has(json, ["video"]) { return .video(try Amazon.BedrockRuntime.VideoBlock.coder.parse(json: json["video"])) }
                if Amazon.BedrockRuntime.has(json, ["searchResult"]) { return .searchResult(try Amazon.BedrockRuntime.SearchResultBlock.coder.parse(json: json["searchResult"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .json(let value): .object([("json", try JSON.coder.json(value))])
                case .text(let value): .object([("text", try String.coder.json(value))])
                case .image(let value): .object([("image", try Amazon.BedrockRuntime.ImageBlock.coder.json(value))])
                case .document(let value): .object([("document", try Amazon.BedrockRuntime.DocumentBlock.coder.json(value))])
                case .video(let value): .object([("video", try Amazon.BedrockRuntime.VideoBlock.coder.json(value))])
                case .searchResult(let value): .object([("searchResult", try Amazon.BedrockRuntime.SearchResultBlock.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

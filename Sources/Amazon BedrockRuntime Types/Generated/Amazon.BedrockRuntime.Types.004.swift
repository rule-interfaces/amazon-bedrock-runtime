public import JSON

extension Amazon.BedrockRuntime {
    public enum SystemContentBlock: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case guardContent(Amazon.BedrockRuntime.GuardrailConverseContentBlock)
        indirect case cachePoint(Amazon.BedrockRuntime.CachePointBlock)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.SystemContentBlock {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try String.coder.parse(json: json["text"])) }
                if Amazon.BedrockRuntime.has(json, ["guardContent"]) { return .guardContent(try Amazon.BedrockRuntime.GuardrailConverseContentBlock.coder.parse(json: json["guardContent"])) }
                if Amazon.BedrockRuntime.has(json, ["cachePoint"]) { return .cachePoint(try Amazon.BedrockRuntime.CachePointBlock.coder.parse(json: json["cachePoint"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): .object([("text", try String.coder.json(value))])
                case .guardContent(let value): .object([("guardContent", try Amazon.BedrockRuntime.GuardrailConverseContentBlock.coder.json(value))])
                case .cachePoint(let value): .object([("cachePoint", try Amazon.BedrockRuntime.CachePointBlock.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

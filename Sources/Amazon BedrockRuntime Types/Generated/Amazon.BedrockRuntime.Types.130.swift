public import JSON

extension Amazon.BedrockRuntime {
    public enum ToolResultBlockDelta: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case json(JSON)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ToolResultBlockDelta {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try String.coder.parse(json: json["text"])) }
                if Amazon.BedrockRuntime.has(json, ["json"]) { return .json(try JSON.coder.parse(json: json["json"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): .object([("text", try String.coder.json(value))])
                case .json(let value): .object([("json", try JSON.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

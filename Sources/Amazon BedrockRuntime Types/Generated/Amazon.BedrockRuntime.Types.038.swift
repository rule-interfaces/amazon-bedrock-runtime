public import JSON

extension Amazon.BedrockRuntime {
    public enum ConverseOutput: Hashable, Sendable, JSON.Coded {
        indirect case message(Amazon.BedrockRuntime.Message)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ConverseOutput {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["message"]) { return .message(try Amazon.BedrockRuntime.Message.coder.parse(json: json["message"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .message(let value): .object([("message", try Amazon.BedrockRuntime.Message.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

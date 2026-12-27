public import JSON

extension Amazon.BedrockRuntime {
    public enum CountTokensInput: Hashable, Sendable, JSON.Coded {
        indirect case invokeModel(Amazon.BedrockRuntime.InvokeModelTokensRequest)
        indirect case converse(Amazon.BedrockRuntime.ConverseTokensRequest)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.CountTokensInput {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["invokeModel"]) { return .invokeModel(try Amazon.BedrockRuntime.InvokeModelTokensRequest.coder.parse(json: json["invokeModel"])) }
                if Amazon.BedrockRuntime.has(json, ["converse"]) { return .converse(try Amazon.BedrockRuntime.ConverseTokensRequest.coder.parse(json: json["converse"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invokeModel(let value): .object([("invokeModel", try Amazon.BedrockRuntime.InvokeModelTokensRequest.coder.json(value))])
                case .converse(let value): .object([("converse", try Amazon.BedrockRuntime.ConverseTokensRequest.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

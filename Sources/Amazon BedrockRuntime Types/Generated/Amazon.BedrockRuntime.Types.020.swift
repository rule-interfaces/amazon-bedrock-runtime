public import JSON

extension Amazon.BedrockRuntime {
    public enum AsyncInvokeOutputDataConfig: Hashable, Sendable, JSON.Coded {
        indirect case s3OutputDataConfig(Amazon.BedrockRuntime.AsyncInvokeS3OutputDataConfig)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["s3OutputDataConfig"]) {
                    return .s3OutputDataConfig(try Amazon.BedrockRuntime.AsyncInvokeS3OutputDataConfig.coder.parse(json: json["s3OutputDataConfig"]))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .s3OutputDataConfig(let value): .object([("s3OutputDataConfig", try Amazon.BedrockRuntime.AsyncInvokeS3OutputDataConfig.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

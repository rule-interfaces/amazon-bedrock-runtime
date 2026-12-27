public import JSON

extension Amazon.BedrockRuntime {
    public enum ResponseStream: Hashable, Sendable, JSON.Coded {
        indirect case chunk(Amazon.BedrockRuntime.PayloadPart)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ResponseStream {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["chunk"]) { return .chunk(try Amazon.BedrockRuntime.PayloadPart.coder.parse(json: json["chunk"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chunk(let value): .object([("chunk", try Amazon.BedrockRuntime.PayloadPart.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.BedrockRuntime.ResponseStream: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        switch self {
        case .chunk: Swift.Mirror(self, children: ["chunk": "hidden"], displayStyle: .enum)
        case .other: Swift.Mirror(self, children: ["other": "hidden"], displayStyle: .enum)
        }
    }
}

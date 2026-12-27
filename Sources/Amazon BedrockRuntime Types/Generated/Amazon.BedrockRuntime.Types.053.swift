public import JSON

extension Amazon.BedrockRuntime {
    public enum GuardrailChecksContentBlock: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksContentBlock {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try String.coder.parse(json: json["text"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): .object([("text", try String.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.BedrockRuntime.GuardrailChecksContentBlock: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        switch self {
        case .text: Swift.Mirror(self, children: ["text": "hidden"], displayStyle: .enum)
        case .other: Swift.Mirror(self, children: ["other": "hidden"], displayStyle: .enum)
        }
    }
}

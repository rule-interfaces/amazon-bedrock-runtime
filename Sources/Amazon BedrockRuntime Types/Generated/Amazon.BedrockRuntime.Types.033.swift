public import JSON

extension Amazon.BedrockRuntime {
    public enum GuardrailConverseContentBlock: Hashable, Sendable, JSON.Coded {
        indirect case text(Amazon.BedrockRuntime.GuardrailConverseTextBlock)
        indirect case image(Amazon.BedrockRuntime.GuardrailConverseImageBlock)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.GuardrailConverseContentBlock {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try Amazon.BedrockRuntime.GuardrailConverseTextBlock.coder.parse(json: json["text"])) }
                if Amazon.BedrockRuntime.has(json, ["image"]) { return .image(try Amazon.BedrockRuntime.GuardrailConverseImageBlock.coder.parse(json: json["image"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): .object([("text", try Amazon.BedrockRuntime.GuardrailConverseTextBlock.coder.json(value))])
                case .image(let value): .object([("image", try Amazon.BedrockRuntime.GuardrailConverseImageBlock.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.BedrockRuntime.GuardrailConverseContentBlock: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        switch self {
        case .text(let value): Swift.Mirror(self, children: ["text": value as Any], displayStyle: .enum)
        case .image: Swift.Mirror(self, children: ["image": "hidden"], displayStyle: .enum)
        case .other: Swift.Mirror(self, children: ["other": "hidden"], displayStyle: .enum)
        }
    }
}

public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648

extension Amazon.BedrockRuntime {
    public enum ReasoningContentBlock: Hashable, Sendable, JSON.Coded {
        indirect case reasoningText(Amazon.BedrockRuntime.ReasoningTextBlock)
        indirect case redactedContent(IETF.RFC.`4648`.Base64.Bytes)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ReasoningContentBlock {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["reasoningText"]) { return .reasoningText(try Amazon.BedrockRuntime.ReasoningTextBlock.coder.parse(json: json["reasoningText"])) }
                if Amazon.BedrockRuntime.has(json, ["redactedContent"]) { return .redactedContent(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json["redactedContent"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reasoningText(let value): .object([("reasoningText", try Amazon.BedrockRuntime.ReasoningTextBlock.coder.json(value))])
                case .redactedContent(let value): .object([("redactedContent", try IETF.RFC.`4648`.Base64.Bytes.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.BedrockRuntime.ReasoningContentBlock: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        switch self {
        case .reasoningText: Swift.Mirror(self, children: ["reasoningText": "hidden"], displayStyle: .enum)
        case .redactedContent(let value): Swift.Mirror(self, children: ["redactedContent": value as Any], displayStyle: .enum)
        case .other: Swift.Mirror(self, children: ["other": "hidden"], displayStyle: .enum)
        }
    }
}

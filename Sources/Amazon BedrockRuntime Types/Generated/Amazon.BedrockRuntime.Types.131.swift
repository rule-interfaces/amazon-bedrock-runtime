public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648

extension Amazon.BedrockRuntime {
    public enum ReasoningContentBlockDelta: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case redactedContent(IETF.RFC.`4648`.Base64.Bytes)
        indirect case signature(String)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ReasoningContentBlockDelta {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["text"]) { return .text(try String.coder.parse(json: json["text"])) }
                if Amazon.BedrockRuntime.has(json, ["redactedContent"]) { return .redactedContent(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json["redactedContent"])) }
                if Amazon.BedrockRuntime.has(json, ["signature"]) { return .signature(try String.coder.parse(json: json["signature"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): .object([("text", try String.coder.json(value))])
                case .redactedContent(let value): .object([("redactedContent", try IETF.RFC.`4648`.Base64.Bytes.coder.json(value))])
                case .signature(let value): .object([("signature", try String.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

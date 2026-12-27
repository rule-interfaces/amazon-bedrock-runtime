public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648

extension Amazon.BedrockRuntime {
    public enum GuardrailConverseImageSource: Hashable, Sendable, JSON.Coded {
        indirect case bytes(IETF.RFC.`4648`.Base64.Bytes)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.GuardrailConverseImageSource {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["bytes"]) { return .bytes(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json["bytes"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bytes(let value): .object([("bytes", try IETF.RFC.`4648`.Base64.Bytes.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

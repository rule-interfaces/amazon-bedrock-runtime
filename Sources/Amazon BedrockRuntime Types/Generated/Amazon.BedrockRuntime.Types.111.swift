public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648

extension Amazon.BedrockRuntime {
    public enum ImageSource: Hashable, Sendable, JSON.Coded {
        indirect case bytes(IETF.RFC.`4648`.Base64.Bytes)
        indirect case s3Location(Amazon.BedrockRuntime.S3Location)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ImageSource {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["bytes"]) { return .bytes(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json["bytes"])) }
                if Amazon.BedrockRuntime.has(json, ["s3Location"]) { return .s3Location(try Amazon.BedrockRuntime.S3Location.coder.parse(json: json["s3Location"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bytes(let value): .object([("bytes", try IETF.RFC.`4648`.Base64.Bytes.coder.json(value))])
                case .s3Location(let value): .object([("s3Location", try Amazon.BedrockRuntime.S3Location.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

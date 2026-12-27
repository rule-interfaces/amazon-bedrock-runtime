public import JSON

extension Amazon.BedrockRuntime {
    public enum ConverseStreamOutput: Hashable, Sendable, JSON.Coded {
        indirect case messageStart(Amazon.BedrockRuntime.MessageStartEvent)
        indirect case contentBlockStart(Amazon.BedrockRuntime.ContentBlockStartEvent)
        indirect case contentBlockDelta(Amazon.BedrockRuntime.ContentBlockDeltaEvent)
        indirect case contentBlockStop(Amazon.BedrockRuntime.ContentBlockStopEvent)
        indirect case messageStop(Amazon.BedrockRuntime.MessageStopEvent)
        indirect case metadata(Amazon.BedrockRuntime.ConverseStreamMetadataEvent)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ConverseStreamOutput {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["messageStart"]) { return .messageStart(try Amazon.BedrockRuntime.MessageStartEvent.coder.parse(json: json["messageStart"])) }
                if Amazon.BedrockRuntime.has(json, ["contentBlockStart"]) { return .contentBlockStart(try Amazon.BedrockRuntime.ContentBlockStartEvent.coder.parse(json: json["contentBlockStart"])) }
                if Amazon.BedrockRuntime.has(json, ["contentBlockDelta"]) { return .contentBlockDelta(try Amazon.BedrockRuntime.ContentBlockDeltaEvent.coder.parse(json: json["contentBlockDelta"])) }
                if Amazon.BedrockRuntime.has(json, ["contentBlockStop"]) { return .contentBlockStop(try Amazon.BedrockRuntime.ContentBlockStopEvent.coder.parse(json: json["contentBlockStop"])) }
                if Amazon.BedrockRuntime.has(json, ["messageStop"]) { return .messageStop(try Amazon.BedrockRuntime.MessageStopEvent.coder.parse(json: json["messageStop"])) }
                if Amazon.BedrockRuntime.has(json, ["metadata"]) { return .metadata(try Amazon.BedrockRuntime.ConverseStreamMetadataEvent.coder.parse(json: json["metadata"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageStart(let value): .object([("messageStart", try Amazon.BedrockRuntime.MessageStartEvent.coder.json(value))])
                case .contentBlockStart(let value): .object([("contentBlockStart", try Amazon.BedrockRuntime.ContentBlockStartEvent.coder.json(value))])
                case .contentBlockDelta(let value): .object([("contentBlockDelta", try Amazon.BedrockRuntime.ContentBlockDeltaEvent.coder.json(value))])
                case .contentBlockStop(let value): .object([("contentBlockStop", try Amazon.BedrockRuntime.ContentBlockStopEvent.coder.json(value))])
                case .messageStop(let value): .object([("messageStop", try Amazon.BedrockRuntime.MessageStopEvent.coder.json(value))])
                case .metadata(let value): .object([("metadata", try Amazon.BedrockRuntime.ConverseStreamMetadataEvent.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

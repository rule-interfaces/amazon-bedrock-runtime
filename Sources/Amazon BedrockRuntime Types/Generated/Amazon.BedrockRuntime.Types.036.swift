public import JSON

extension Amazon.BedrockRuntime {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case auto(JSON)
        indirect case any(JSON)
        indirect case tool(Amazon.BedrockRuntime.SpecificToolChoice)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.ToolChoice {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["auto"]) { return .auto(try JSON.coder.parse(json: json["auto"])) }
                if Amazon.BedrockRuntime.has(json, ["any"]) { return .any(try JSON.coder.parse(json: json["any"])) }
                if Amazon.BedrockRuntime.has(json, ["tool"]) { return .tool(try Amazon.BedrockRuntime.SpecificToolChoice.coder.parse(json: json["tool"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): .object([("auto", try JSON.coder.json(value))])
                case .any(let value): .object([("any", try JSON.coder.json(value))])
                case .tool(let value): .object([("tool", try Amazon.BedrockRuntime.SpecificToolChoice.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

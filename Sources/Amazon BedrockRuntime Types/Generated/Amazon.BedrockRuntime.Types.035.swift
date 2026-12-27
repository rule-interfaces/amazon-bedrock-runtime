public import JSON

extension Amazon.BedrockRuntime {
    public enum Tool: Hashable, Sendable, JSON.Coded {
        indirect case toolSpec(Amazon.BedrockRuntime.ToolSpecification)
        indirect case systemTool(Amazon.BedrockRuntime.SystemTool)
        indirect case cachePoint(Amazon.BedrockRuntime.CachePointBlock)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.Tool {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["toolSpec"]) { return .toolSpec(try Amazon.BedrockRuntime.ToolSpecification.coder.parse(json: json["toolSpec"])) }
                if Amazon.BedrockRuntime.has(json, ["systemTool"]) { return .systemTool(try Amazon.BedrockRuntime.SystemTool.coder.parse(json: json["systemTool"])) }
                if Amazon.BedrockRuntime.has(json, ["cachePoint"]) { return .cachePoint(try Amazon.BedrockRuntime.CachePointBlock.coder.parse(json: json["cachePoint"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolSpec(let value): .object([("toolSpec", try Amazon.BedrockRuntime.ToolSpecification.coder.json(value))])
                case .systemTool(let value): .object([("systemTool", try Amazon.BedrockRuntime.SystemTool.coder.json(value))])
                case .cachePoint(let value): .object([("cachePoint", try Amazon.BedrockRuntime.CachePointBlock.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

public import JSON

extension Amazon.BedrockRuntime {
    public enum OutputFormatStructure: Hashable, Sendable, JSON.Coded {
        indirect case jsonSchema(Amazon.BedrockRuntime.JsonSchemaDefinition)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.OutputFormatStructure {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["jsonSchema"]) { return .jsonSchema(try Amazon.BedrockRuntime.JsonSchemaDefinition.coder.parse(json: json["jsonSchema"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jsonSchema(let value): .object([("jsonSchema", try Amazon.BedrockRuntime.JsonSchemaDefinition.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

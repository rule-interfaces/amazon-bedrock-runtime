public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonSchemaDefinition: Hashable, Sendable, JSON.Coded {
        public var schema: String
        public var name: String?
        public var description: String?

        public init(schema: String, name: String? = nil, description: String? = nil) {
            self.schema = schema
            self.name = name
            self.description = description
        }
    }
}

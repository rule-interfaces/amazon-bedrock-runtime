import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSpecification: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("inputSchema")
        public var inputSchema: Amazon.BedrockRuntime.ToolInputSchema
        public var description: String?
        public var strict: Bool?

        public init(name: String, inputSchema: Amazon.BedrockRuntime.ToolInputSchema, description: String? = nil, strict: Bool? = nil) {
            self.name = name
            self.inputSchema = inputSchema
            self.description = description
            self.strict = strict
        }
    }
}

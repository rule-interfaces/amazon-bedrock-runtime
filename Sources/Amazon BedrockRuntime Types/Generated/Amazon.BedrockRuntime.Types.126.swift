import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolUseBlockStart: Hashable, Sendable, JSON.Coded {
        @Named("toolUseId")
        public var toolUseId: String
        public var name: String
        public var type: String?

        public init(toolUseId: String, name: String, type: String? = nil) {
            self.toolUseId = toolUseId
            self.name = name
            self.type = type
        }
    }
}

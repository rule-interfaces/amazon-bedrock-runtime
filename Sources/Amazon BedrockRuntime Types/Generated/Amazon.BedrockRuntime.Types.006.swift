import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolConfiguration: Hashable, Sendable, JSON.Coded {
        public var tools: [Amazon.BedrockRuntime.Tool]
        @Named("toolChoice")
        public var toolChoice: Amazon.BedrockRuntime.ToolChoice?

        public init(tools: [Amazon.BedrockRuntime.Tool], toolChoice: Amazon.BedrockRuntime.ToolChoice? = nil) {
            self.tools = tools
            self.toolChoice = toolChoice
        }
    }
}

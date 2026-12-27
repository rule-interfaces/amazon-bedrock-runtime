public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolAdditionBlock: Hashable, Sendable, JSON.Coded {
        public var tool: Amazon.BedrockRuntime.ToolReference

        public init(tool: Amazon.BedrockRuntime.ToolReference) {
            self.tool = tool
        }
    }
}

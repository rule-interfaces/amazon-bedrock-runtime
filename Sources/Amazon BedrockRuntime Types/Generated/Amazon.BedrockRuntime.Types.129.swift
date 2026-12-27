public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolUseBlockDelta: Hashable, Sendable, JSON.Coded {
        public var input: String

        public init(input: String) {
            self.input = input
        }
    }
}

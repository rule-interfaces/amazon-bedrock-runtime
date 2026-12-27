import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentBlockStartEvent: Hashable, Sendable, JSON.Coded {
        public var start: Amazon.BedrockRuntime.ContentBlockStart
        @Named("contentBlockIndex")
        public var contentBlockIndex: Int32

        public init(start: Amazon.BedrockRuntime.ContentBlockStart, contentBlockIndex: Int32) {
            self.start = start
            self.contentBlockIndex = contentBlockIndex
        }
    }
}

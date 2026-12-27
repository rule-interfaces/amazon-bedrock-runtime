import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentBlockDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: Amazon.BedrockRuntime.ContentBlockDelta
        @Named("contentBlockIndex")
        public var contentBlockIndex: Int32

        public init(delta: Amazon.BedrockRuntime.ContentBlockDelta, contentBlockIndex: Int32) {
            self.delta = delta
            self.contentBlockIndex = contentBlockIndex
        }
    }
}

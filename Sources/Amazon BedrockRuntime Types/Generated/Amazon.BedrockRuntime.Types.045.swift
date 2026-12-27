import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentBlockStopEvent: Hashable, Sendable, JSON.Coded {
        @Named("contentBlockIndex")
        public var contentBlockIndex: Int32

        public init(contentBlockIndex: Int32) {
            self.contentBlockIndex = contentBlockIndex
        }
    }
}

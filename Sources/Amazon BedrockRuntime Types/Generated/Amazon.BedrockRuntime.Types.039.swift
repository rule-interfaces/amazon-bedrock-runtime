import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUsage: Hashable, Sendable, JSON.Coded {
        @Named("inputTokens")
        public var inputTokens: Int32
        @Named("outputTokens")
        public var outputTokens: Int32
        @Named("totalTokens")
        public var totalTokens: Int32
        @Named("cacheReadInputTokens")
        public var cacheReadInputTokens: Int32?
        @Named("cacheWriteInputTokens")
        public var cacheWriteInputTokens: Int32?
        @Named("cacheDetails")
        public var cacheDetails: [Amazon.BedrockRuntime.CacheDetail]?

        public init(
            inputTokens: Int32,
            outputTokens: Int32,
            totalTokens: Int32,
            cacheReadInputTokens: Int32? = nil,
            cacheWriteInputTokens: Int32? = nil,
            cacheDetails: [Amazon.BedrockRuntime.CacheDetail]? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.cacheWriteInputTokens = cacheWriteInputTokens
            self.cacheDetails = cacheDetails
        }
    }
}

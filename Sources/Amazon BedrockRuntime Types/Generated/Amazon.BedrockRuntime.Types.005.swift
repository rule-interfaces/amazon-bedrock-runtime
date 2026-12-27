import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("maxTokens")
        public var maxTokens: Int32?
        public var temperature: Double?
        @Named("topP")
        public var topP: Double?
        @Named("stopSequences")
        public var stopSequences: [String]?

        public init(maxTokens: Int32? = nil, temperature: Double? = nil, topP: Double? = nil, stopSequences: [String]? = nil) {
            self.maxTokens = maxTokens
            self.temperature = temperature
            self.topP = topP
            self.stopSequences = stopSequences
        }
    }
}

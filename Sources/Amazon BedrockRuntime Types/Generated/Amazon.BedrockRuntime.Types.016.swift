import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountTokensResponse: Hashable, Sendable, JSON.Coded {
        @Named("inputTokens")
        public var inputTokens: Int32

        public init(inputTokens: Int32) {
            self.inputTokens = inputTokens
        }
    }
}

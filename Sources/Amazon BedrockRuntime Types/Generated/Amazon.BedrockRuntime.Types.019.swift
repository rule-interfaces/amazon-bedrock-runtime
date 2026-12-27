import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAsyncInvokesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("asyncInvokeSummaries")
        public var asyncInvokeSummaries: [Amazon.BedrockRuntime.AsyncInvokeSummary]?

        public init(nextToken: String? = nil, asyncInvokeSummaries: [Amazon.BedrockRuntime.AsyncInvokeSummary]? = nil) {
            self.nextToken = nextToken
            self.asyncInvokeSummaries = asyncInvokeSummaries
        }
    }
}

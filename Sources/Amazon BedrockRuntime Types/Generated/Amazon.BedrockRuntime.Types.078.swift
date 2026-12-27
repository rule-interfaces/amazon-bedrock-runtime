public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultBlock: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var title: String
        public var content: [Amazon.BedrockRuntime.SearchResultContentBlock]
        public var citations: Amazon.BedrockRuntime.CitationsConfig?

        public init(source: String, title: String, content: [Amazon.BedrockRuntime.SearchResultContentBlock], citations: Amazon.BedrockRuntime.CitationsConfig? = nil) {
            self.source = source
            self.title = title
            self.content = content
            self.citations = citations
        }
    }
}

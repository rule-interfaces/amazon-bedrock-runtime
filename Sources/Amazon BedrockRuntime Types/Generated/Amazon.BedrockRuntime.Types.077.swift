public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CitationsContentBlock: Hashable, Sendable, JSON.Coded {
        public var content: [Amazon.BedrockRuntime.CitationGeneratedContent]?
        public var citations: [Amazon.BedrockRuntime.Citation]?

        public init(content: [Amazon.BedrockRuntime.CitationGeneratedContent]? = nil, citations: [Amazon.BedrockRuntime.Citation]? = nil) {
            self.content = content
            self.citations = citations
        }
    }
}

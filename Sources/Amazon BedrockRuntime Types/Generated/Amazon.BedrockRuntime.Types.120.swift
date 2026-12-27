import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Citation: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var source: String?
        @Named("sourceContent")
        public var sourceContent: [Amazon.BedrockRuntime.CitationSourceContent]?
        public var location: Amazon.BedrockRuntime.CitationLocation?

        public init(title: String? = nil, source: String? = nil, sourceContent: [Amazon.BedrockRuntime.CitationSourceContent]? = nil, location: Amazon.BedrockRuntime.CitationLocation? = nil) {
            self.title = title
            self.source = source
            self.sourceContent = sourceContent
            self.location = location
        }
    }
}

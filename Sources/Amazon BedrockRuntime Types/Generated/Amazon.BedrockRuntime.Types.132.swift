import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CitationsDelta: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var source: String?
        @Named("sourceContent")
        public var sourceContent: [Amazon.BedrockRuntime.CitationSourceContentDelta]?
        public var location: Amazon.BedrockRuntime.CitationLocation?

        public init(title: String? = nil, source: String? = nil, sourceContent: [Amazon.BedrockRuntime.CitationSourceContentDelta]? = nil, location: Amazon.BedrockRuntime.CitationLocation? = nil) {
            self.title = title
            self.source = source
            self.sourceContent = sourceContent
            self.location = location
        }
    }
}

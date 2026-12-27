public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CitationSourceContentDelta: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}

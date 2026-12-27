import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultLocation: Hashable, Sendable, JSON.Coded {
        @Named("searchResultIndex")
        public var searchResultIndex: Int32?
        public var start: Int32?
        public var end: Int32?

        public init(searchResultIndex: Int32? = nil, start: Int32? = nil, end: Int32? = nil) {
            self.searchResultIndex = searchResultIndex
            self.start = start
            self.end = end
        }
    }
}

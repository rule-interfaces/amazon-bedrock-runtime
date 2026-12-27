import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentChunkLocation: Hashable, Sendable, JSON.Coded {
        @Named("documentIndex")
        public var documentIndex: Int32?
        public var start: Int32?
        public var end: Int32?

        public init(documentIndex: Int32? = nil, start: Int32? = nil, end: Int32? = nil) {
            self.documentIndex = documentIndex
            self.start = start
            self.end = end
        }
    }
}

public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebLocation: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var domain: String?

        public init(url: String? = nil, domain: String? = nil) {
            self.url = url
            self.domain = domain
        }
    }
}

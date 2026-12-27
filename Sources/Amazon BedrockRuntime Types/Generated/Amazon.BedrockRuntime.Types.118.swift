public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningTextBlock: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var signature: String?

        public init(text: String, signature: String? = nil) {
            self.text = text
            self.signature = signature
        }
    }
}

extension Amazon.BedrockRuntime.ReasoningTextBlock: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "text": "hidden",
                "signature": signature.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

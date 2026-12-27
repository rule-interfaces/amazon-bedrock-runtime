public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageBlockDelta: Hashable, Sendable, JSON.Coded {
        public var source: Amazon.BedrockRuntime.ImageSource?
        public var error: Amazon.BedrockRuntime.ErrorBlock?

        public init(source: Amazon.BedrockRuntime.ImageSource? = nil, error: Amazon.BedrockRuntime.ErrorBlock? = nil) {
            self.source = source
            self.error = error
        }
    }
}

extension Amazon.BedrockRuntime.ImageBlockDelta: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "source": source.map { _ in "hidden" } as Any,
                "error": error.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

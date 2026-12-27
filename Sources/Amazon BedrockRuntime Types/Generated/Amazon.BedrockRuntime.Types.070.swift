public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageBlock: Hashable, Sendable, JSON.Coded {
        public var format: Amazon.BedrockRuntime.ImageBlock.Format
        public var source: Amazon.BedrockRuntime.ImageSource
        public var error: Amazon.BedrockRuntime.ErrorBlock?

        public init(format: Amazon.BedrockRuntime.ImageBlock.Format, source: Amazon.BedrockRuntime.ImageSource, error: Amazon.BedrockRuntime.ErrorBlock? = nil) {
            self.format = format
            self.source = source
            self.error = error
        }
    }
}

extension Amazon.BedrockRuntime.ImageBlock.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "jpeg": .jpeg
            case "gif": .gif
            case "webp": .webp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .jpeg: "jpeg"
        case .gif: "gif"
        case .webp: "webp"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.ImageBlock {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpeg
        case gif
        case webp
        case other(String)
    }
}

extension Amazon.BedrockRuntime.ImageBlock: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "format": format as Any,
                "source": "hidden",
                "error": error.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailImageBlock: Hashable, Sendable, JSON.Coded {
        public var format: Amazon.BedrockRuntime.GuardrailImageBlock.Format
        public var source: Amazon.BedrockRuntime.GuardrailImageSource

        public init(format: Amazon.BedrockRuntime.GuardrailImageBlock.Format, source: Amazon.BedrockRuntime.GuardrailImageSource) {
            self.format = format
            self.source = source
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailImageBlock.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "jpeg": .jpeg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .jpeg: "jpeg"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailImageBlock {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpeg
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailImageBlock: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "format": "hidden",
                "source": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

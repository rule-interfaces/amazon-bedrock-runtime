public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailConverseImageBlock: Hashable, Sendable, JSON.Coded {
        public var format: Amazon.BedrockRuntime.GuardrailConverseImageBlock.Format
        public var source: Amazon.BedrockRuntime.GuardrailConverseImageSource

        public init(format: Amazon.BedrockRuntime.GuardrailConverseImageBlock.Format, source: Amazon.BedrockRuntime.GuardrailConverseImageSource) {
            self.format = format
            self.source = source
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailConverseImageBlock.Format {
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

extension Amazon.BedrockRuntime.GuardrailConverseImageBlock {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpeg
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailConverseImageBlock: Swift.CustomReflectable {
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

public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageBlockStart: Hashable, Sendable, JSON.Coded {
        public var format: Amazon.BedrockRuntime.ImageBlockStart.Format

        public init(format: Amazon.BedrockRuntime.ImageBlockStart.Format) {
            self.format = format
        }
    }
}

extension Amazon.BedrockRuntime.ImageBlockStart.Format {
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

extension Amazon.BedrockRuntime.ImageBlockStart {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpeg
        case gif
        case webp
        case other(String)
    }
}

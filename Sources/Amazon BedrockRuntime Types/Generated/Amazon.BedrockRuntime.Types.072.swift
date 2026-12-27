public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoBlock: Hashable, Sendable, JSON.Coded {
        public var format: Amazon.BedrockRuntime.VideoBlock.Format
        public var source: Amazon.BedrockRuntime.VideoSource

        public init(format: Amazon.BedrockRuntime.VideoBlock.Format, source: Amazon.BedrockRuntime.VideoSource) {
            self.format = format
            self.source = source
        }
    }
}

extension Amazon.BedrockRuntime.VideoBlock.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mkv": .mkv
            case "mov": .mov
            case "mp4": .mp4
            case "webm": .webm
            case "flv": .flv
            case "mpeg": .mpeg
            case "mpg": .mpg
            case "wmv": .wmv
            case "three_gp": .threeGp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mkv: "mkv"
        case .mov: "mov"
        case .mp4: "mp4"
        case .webm: "webm"
        case .flv: "flv"
        case .mpeg: "mpeg"
        case .mpg: "mpg"
        case .wmv: "wmv"
        case .threeGp: "three_gp"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.VideoBlock {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mkv
        case mov
        case mp4
        case webm
        case flv
        case mpeg
        case mpg
        case wmv
        case threeGp
        case other(String)
    }
}

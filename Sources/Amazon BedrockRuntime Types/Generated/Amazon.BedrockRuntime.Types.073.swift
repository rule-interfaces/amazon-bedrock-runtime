public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioBlock: Hashable, Sendable, JSON.Coded {
        public var format: Amazon.BedrockRuntime.AudioBlock.Format
        public var source: Amazon.BedrockRuntime.AudioSource
        public var error: Amazon.BedrockRuntime.ErrorBlock?

        public init(format: Amazon.BedrockRuntime.AudioBlock.Format, source: Amazon.BedrockRuntime.AudioSource, error: Amazon.BedrockRuntime.ErrorBlock? = nil) {
            self.format = format
            self.source = source
            self.error = error
        }
    }
}

extension Amazon.BedrockRuntime.AudioBlock.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp3": .mp3
            case "opus": .opus
            case "wav": .wav
            case "aac": .aac
            case "flac": .flac
            case "mp4": .mp4
            case "ogg": .ogg
            case "mkv": .mkv
            case "mka": .mka
            case "x-aac": .xAac
            case "m4a": .m4a
            case "mpeg": .mpeg
            case "mpga": .mpga
            case "pcm": .pcm
            case "webm": .webm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp3: "mp3"
        case .opus: "opus"
        case .wav: "wav"
        case .aac: "aac"
        case .flac: "flac"
        case .mp4: "mp4"
        case .ogg: "ogg"
        case .mkv: "mkv"
        case .mka: "mka"
        case .xAac: "x-aac"
        case .m4a: "m4a"
        case .mpeg: "mpeg"
        case .mpga: "mpga"
        case .pcm: "pcm"
        case .webm: "webm"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.AudioBlock {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp3
        case opus
        case wav
        case aac
        case flac
        case mp4
        case ogg
        case mkv
        case mka
        case xAac
        case m4a
        case mpeg
        case mpga
        case pcm
        case webm
        case other(String)
    }
}

extension Amazon.BedrockRuntime.AudioBlock: Swift.CustomReflectable {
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

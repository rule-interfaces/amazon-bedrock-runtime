import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailStreamConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("guardrailIdentifier")
        public var guardrailIdentifier: String?
        @Named("guardrailVersion")
        public var guardrailVersion: String?
        public var trace: Amazon.BedrockRuntime.GuardrailStreamConfiguration.Trace?
        @Named("streamProcessingMode")
        public var streamProcessingMode: Amazon.BedrockRuntime.GuardrailStreamConfiguration.StreamProcessingMode?

        public init(
            guardrailIdentifier: String? = nil,
            guardrailVersion: String? = nil,
            trace: Amazon.BedrockRuntime.GuardrailStreamConfiguration.Trace? = nil,
            streamProcessingMode: Amazon.BedrockRuntime.GuardrailStreamConfiguration.StreamProcessingMode? = nil
        ) {
            self.guardrailIdentifier = guardrailIdentifier
            self.guardrailVersion = guardrailVersion
            self.trace = trace
            self.streamProcessingMode = streamProcessingMode
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailStreamConfiguration.Trace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "enabled_full": .enabledFull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .enabledFull: "enabled_full"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailStreamConfiguration.StreamProcessingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sync": .sync
            case "async": .async
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sync: "sync"
        case .async: "async"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailStreamConfiguration {
    public enum Trace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case enabledFull
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailStreamConfiguration {
    public enum StreamProcessingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sync
        case async
        case other(String)
    }
}

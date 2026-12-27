import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageStopEvent: Hashable, Sendable, JSON.Coded {
        @Named("stopReason")
        public var stopReason: Amazon.BedrockRuntime.MessageStopEvent.StopReason
        @Named("additionalModelResponseFields")
        public var additionalModelResponseFields: JSON?

        public init(stopReason: Amazon.BedrockRuntime.MessageStopEvent.StopReason, additionalModelResponseFields: JSON? = nil) {
            self.stopReason = stopReason
            self.additionalModelResponseFields = additionalModelResponseFields
        }
    }
}

extension Amazon.BedrockRuntime.MessageStopEvent.StopReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "end_turn": .endTurn
            case "tool_use": .toolUse
            case "max_tokens": .maxTokens
            case "stop_sequence": .stopSequence
            case "guardrail_intervened": .guardrailIntervened
            case "content_filtered": .contentFiltered
            case "malformed_model_output": .malformedModelOutput
            case "malformed_tool_use": .malformedToolUse
            case "model_context_window_exceeded": .modelContextWindowExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endTurn: "end_turn"
        case .toolUse: "tool_use"
        case .maxTokens: "max_tokens"
        case .stopSequence: "stop_sequence"
        case .guardrailIntervened: "guardrail_intervened"
        case .contentFiltered: "content_filtered"
        case .malformedModelOutput: "malformed_model_output"
        case .malformedToolUse: "malformed_tool_use"
        case .modelContextWindowExceeded: "model_context_window_exceeded"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.MessageStopEvent {
    public enum StopReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endTurn
        case toolUse
        case maxTokens
        case stopSequence
        case guardrailIntervened
        case contentFiltered
        case malformedModelOutput
        case malformedToolUse
        case modelContextWindowExceeded
        case other(String)
    }
}

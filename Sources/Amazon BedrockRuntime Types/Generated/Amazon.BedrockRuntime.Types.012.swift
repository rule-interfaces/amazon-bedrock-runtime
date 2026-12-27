import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConverseResponse: Hashable, Sendable, JSON.Coded {
        public var output: Amazon.BedrockRuntime.ConverseOutput
        @Named("stopReason")
        public var stopReason: Amazon.BedrockRuntime.ConverseResponse.StopReason
        public var usage: Amazon.BedrockRuntime.TokenUsage
        public var metrics: Amazon.BedrockRuntime.ConverseMetrics
        @Named("additionalModelResponseFields")
        public var additionalModelResponseFields: JSON?
        public var trace: Amazon.BedrockRuntime.ConverseTrace?
        @Named("performanceConfig")
        public var performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration?
        @Named("serviceTier")
        public var serviceTier: Amazon.BedrockRuntime.ServiceTier?

        public init(
            output: Amazon.BedrockRuntime.ConverseOutput,
            stopReason: Amazon.BedrockRuntime.ConverseResponse.StopReason,
            usage: Amazon.BedrockRuntime.TokenUsage,
            metrics: Amazon.BedrockRuntime.ConverseMetrics,
            additionalModelResponseFields: JSON? = nil,
            trace: Amazon.BedrockRuntime.ConverseTrace? = nil,
            performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration? = nil,
            serviceTier: Amazon.BedrockRuntime.ServiceTier? = nil
        ) {
            self.output = output
            self.stopReason = stopReason
            self.usage = usage
            self.metrics = metrics
            self.additionalModelResponseFields = additionalModelResponseFields
            self.trace = trace
            self.performanceConfig = performanceConfig
            self.serviceTier = serviceTier
        }
    }
}

extension Amazon.BedrockRuntime.ConverseResponse.StopReason {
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

extension Amazon.BedrockRuntime.ConverseResponse {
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

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyGuardrailResponse: Hashable, Sendable, JSON.Coded {
        public var usage: Amazon.BedrockRuntime.GuardrailUsage
        public var action: Amazon.BedrockRuntime.ApplyGuardrailResponse.Action
        public var outputs: [Amazon.BedrockRuntime.GuardrailOutputContent]
        public var assessments: [Amazon.BedrockRuntime.GuardrailAssessment]
        @Named("actionReason")
        public var actionReason: String?
        @Named("guardrailCoverage")
        public var guardrailCoverage: Amazon.BedrockRuntime.GuardrailCoverage?

        public init(
            usage: Amazon.BedrockRuntime.GuardrailUsage,
            action: Amazon.BedrockRuntime.ApplyGuardrailResponse.Action,
            outputs: [Amazon.BedrockRuntime.GuardrailOutputContent],
            assessments: [Amazon.BedrockRuntime.GuardrailAssessment],
            actionReason: String? = nil,
            guardrailCoverage: Amazon.BedrockRuntime.GuardrailCoverage? = nil
        ) {
            self.usage = usage
            self.action = action
            self.outputs = outputs
            self.assessments = assessments
            self.actionReason = actionReason
            self.guardrailCoverage = guardrailCoverage
        }
    }
}

extension Amazon.BedrockRuntime.ApplyGuardrailResponse.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "GUARDRAIL_INTERVENED": .guardrailIntervened
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .guardrailIntervened: "GUARDRAIL_INTERVENED"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.ApplyGuardrailResponse {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case guardrailIntervened
        case other(String)
    }
}

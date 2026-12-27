import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksUsageResults: Hashable, Sendable, JSON.Coded {
        @Named("contentFilter")
        public var contentFilter: Amazon.BedrockRuntime.GuardrailChecksContentFilterUsage?
        @Named("promptAttack")
        public var promptAttack: Amazon.BedrockRuntime.GuardrailChecksPromptAttackUsage?
        @Named("sensitiveInformation")
        public var sensitiveInformation: Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationUsage?

        public init(
            contentFilter: Amazon.BedrockRuntime.GuardrailChecksContentFilterUsage? = nil,
            promptAttack: Amazon.BedrockRuntime.GuardrailChecksPromptAttackUsage? = nil,
            sensitiveInformation: Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationUsage? = nil
        ) {
            self.contentFilter = contentFilter
            self.promptAttack = promptAttack
            self.sensitiveInformation = sensitiveInformation
        }
    }
}

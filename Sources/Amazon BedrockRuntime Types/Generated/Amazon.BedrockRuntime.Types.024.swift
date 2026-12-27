import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksConfig: Hashable, Sendable, JSON.Coded {
        @Named("contentFilter")
        public var contentFilter: Amazon.BedrockRuntime.GuardrailChecksContentFilterConfig?
        @Named("promptAttack")
        public var promptAttack: Amazon.BedrockRuntime.GuardrailChecksPromptAttackConfig?
        @Named("sensitiveInformation")
        public var sensitiveInformation: Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationConfig?

        public init(
            contentFilter: Amazon.BedrockRuntime.GuardrailChecksContentFilterConfig? = nil,
            promptAttack: Amazon.BedrockRuntime.GuardrailChecksPromptAttackConfig? = nil,
            sensitiveInformation: Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationConfig? = nil
        ) {
            self.contentFilter = contentFilter
            self.promptAttack = promptAttack
            self.sensitiveInformation = sensitiveInformation
        }
    }
}

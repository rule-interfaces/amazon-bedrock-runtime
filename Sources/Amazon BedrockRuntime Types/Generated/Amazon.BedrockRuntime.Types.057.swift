import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksResults: Hashable, Sendable, JSON.Coded {
        @Named("contentFilter")
        public var contentFilter: Amazon.BedrockRuntime.GuardrailChecksContentFilterResult?
        @Named("promptAttack")
        public var promptAttack: Amazon.BedrockRuntime.GuardrailChecksPromptAttackResult?
        @Named("sensitiveInformation")
        public var sensitiveInformation: Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationResult?

        public init(
            contentFilter: Amazon.BedrockRuntime.GuardrailChecksContentFilterResult? = nil,
            promptAttack: Amazon.BedrockRuntime.GuardrailChecksPromptAttackResult? = nil,
            sensitiveInformation: Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationResult? = nil
        ) {
            self.contentFilter = contentFilter
            self.promptAttack = promptAttack
            self.sensitiveInformation = sensitiveInformation
        }
    }
}

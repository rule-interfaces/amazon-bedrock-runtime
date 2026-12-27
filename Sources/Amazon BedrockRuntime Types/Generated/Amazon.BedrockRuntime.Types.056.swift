public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksSensitiveInformationConfig: Hashable, Sendable, JSON.Coded {
        public var entities: [Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationEntityConfig]

        public init(entities: [Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationEntityConfig]) {
            self.entities = entities
        }
    }
}

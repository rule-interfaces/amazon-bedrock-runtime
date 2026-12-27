public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path {
    public struct GuardrailIdentifier: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
        package let guardrailIdentifier: String
    }
}

extension Amazon.BedrockRuntime.Path {
    public func guardrailIdentifier(_ guardrailIdentifier: String) -> Amazon.BedrockRuntime.Path.GuardrailIdentifier { .init(contract: contract, guardrailIdentifier: guardrailIdentifier) }
}

public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path.GuardrailIdentifier {
    public struct Version: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
        package let guardrailIdentifier: String
    }
}

extension Amazon.BedrockRuntime.Path.GuardrailIdentifier {
    public var version: Amazon.BedrockRuntime.Path.GuardrailIdentifier.Version { .init(contract: contract, guardrailIdentifier: guardrailIdentifier) }
}

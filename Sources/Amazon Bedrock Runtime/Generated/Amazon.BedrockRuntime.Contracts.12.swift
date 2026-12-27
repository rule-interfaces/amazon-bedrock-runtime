public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path {
    public struct GuardrailChecks: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
    }
}

extension Amazon.BedrockRuntime.Path {
    public var guardrailChecks: Amazon.BedrockRuntime.Path.GuardrailChecks { .init(contract: contract) }
}

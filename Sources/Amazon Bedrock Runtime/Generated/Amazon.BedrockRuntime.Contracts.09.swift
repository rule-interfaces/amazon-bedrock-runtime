public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path {
    public struct Guardrail: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
    }
}

extension Amazon.BedrockRuntime.Path {
    public var guardrail: Amazon.BedrockRuntime.Path.Guardrail { .init(contract: contract) }
}

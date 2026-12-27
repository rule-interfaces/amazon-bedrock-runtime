public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path {
    public struct Model: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
    }
}

extension Amazon.BedrockRuntime.Path {
    public var model: Amazon.BedrockRuntime.Path.Model { .init(contract: contract) }
}

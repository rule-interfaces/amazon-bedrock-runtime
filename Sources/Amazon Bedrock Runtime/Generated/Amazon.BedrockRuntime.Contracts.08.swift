public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime {
    public struct Path: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API

        public init(_ api: AmazonBedrockRuntimeContracts.API) { contract = api }
    }
}

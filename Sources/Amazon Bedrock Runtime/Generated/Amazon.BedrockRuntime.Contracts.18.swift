public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path {
    public struct InvocationArn: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
        package let invocationArn: String
    }
}

extension Amazon.BedrockRuntime.Path {
    public func invocationArn(_ invocationArn: String) -> Amazon.BedrockRuntime.Path.InvocationArn { .init(contract: contract, invocationArn: invocationArn) }
}

extension Amazon.BedrockRuntime.Path.InvocationArn {
    public func getAsyncInvoke() async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.GetAsyncInvokeResponse {
        try await self.contract.asyncInvoke.getAsyncInvoke(invocationArn: self.invocationArn)
    }
}

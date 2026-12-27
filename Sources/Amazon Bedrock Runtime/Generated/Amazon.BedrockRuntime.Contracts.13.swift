public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path.GuardrailChecks {
    public struct Invoke: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
    }
}

extension Amazon.BedrockRuntime.Path.GuardrailChecks {
    public var invoke: Amazon.BedrockRuntime.Path.GuardrailChecks.Invoke { .init(contract: contract) }
}

extension Amazon.BedrockRuntime.Path.GuardrailChecks.Invoke {
    public func invokeGuardrailChecks(
        messages: [Amazon.BedrockRuntime.GuardrailChecksMessage],
        checks: Amazon.BedrockRuntime.GuardrailChecksConfig
    ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.InvokeGuardrailChecksResponse {
        try await self.contract.guardrailChecks.invoke.invokeGuardrailChecks(AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.Request.InvokeGuardrailChecks(messages: messages, checks: checks))
    }
}

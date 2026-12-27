public import Amazon_BedrockRuntime_Types

extension Amazon.BedrockRuntime.Path.GuardrailIdentifier {
    public struct GuardrailVersion: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
        package let guardrailIdentifier: String
        package let guardrailVersion: String
    }
}

extension Amazon.BedrockRuntime.Path.GuardrailIdentifier {
    public func guardrailVersion(_ guardrailVersion: String) -> Amazon.BedrockRuntime.Path.GuardrailIdentifier.GuardrailVersion {
        .init(contract: contract, guardrailIdentifier: guardrailIdentifier, guardrailVersion: guardrailVersion)
    }
}

extension Amazon.BedrockRuntime.Path.GuardrailIdentifier.GuardrailVersion {
    public func applyGuardrail(
        source: AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.Source,
        content: [Amazon.BedrockRuntime.GuardrailContentBlock],
        outputScope: AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.OutputScope? = nil
    ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.ApplyGuardrailResponse {
        try await self.contract.guardrail.version.applyGuardrail(
            guardrailIdentifier: self.guardrailIdentifier,
            guardrailVersion: self.guardrailVersion,
            AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail(source: source, content: content, outputScope: outputScope)
        )
    }
}

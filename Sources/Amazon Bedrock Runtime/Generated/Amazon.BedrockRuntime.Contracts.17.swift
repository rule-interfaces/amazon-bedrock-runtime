public import Amazon_BedrockRuntime_Types
public import Async_Sequence
public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import JSON

extension Amazon.BedrockRuntime.Path {
    public struct ModelStep: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
        package let modelId: String
    }
}

extension Amazon.BedrockRuntime.Path {
    public func model(_ modelId: String) -> Amazon.BedrockRuntime.Path.ModelStep { .init(contract: contract, modelId: modelId) }
}

extension Amazon.BedrockRuntime.Path.ModelStep {
    public func converse(
        messages: [Amazon.BedrockRuntime.Message]? = nil,
        system: [Amazon.BedrockRuntime.SystemContentBlock]? = nil,
        inferenceConfig: Amazon.BedrockRuntime.InferenceConfiguration? = nil,
        toolConfig: Amazon.BedrockRuntime.ToolConfiguration? = nil,
        guardrailConfig: Amazon.BedrockRuntime.GuardrailConfiguration? = nil,
        projectIdentifier: String? = nil,
        additionalModelRequestFields: JSON? = nil,
        promptVariables: [String: Amazon.BedrockRuntime.PromptVariableValues]? = nil,
        additionalModelResponseFieldPaths: [String]? = nil,
        requestMetadata: [String: String]? = nil,
        performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration? = nil,
        serviceTier: Amazon.BedrockRuntime.ServiceTier? = nil,
        outputConfig: Amazon.BedrockRuntime.OutputConfig? = nil
    ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.ConverseResponse {
        try await self.contract.modelValue.converse(
            modelId: self.modelId,
            AmazonBedrockRuntimeContracts.API.ModelValue.Request.Converse(
                messages: messages,
                system: system,
                inferenceConfig: inferenceConfig,
                toolConfig: toolConfig,
                guardrailConfig: guardrailConfig,
                projectIdentifier: projectIdentifier,
                additionalModelRequestFields: additionalModelRequestFields,
                promptVariables: promptVariables,
                additionalModelResponseFieldPaths: additionalModelResponseFieldPaths,
                requestMetadata: requestMetadata,
                performanceConfig: performanceConfig,
                serviceTier: serviceTier,
                outputConfig: outputConfig
            )
        )
    }

    public func converseStream(
        messages: [Amazon.BedrockRuntime.Message]? = nil,
        system: [Amazon.BedrockRuntime.SystemContentBlock]? = nil,
        inferenceConfig: Amazon.BedrockRuntime.InferenceConfiguration? = nil,
        toolConfig: Amazon.BedrockRuntime.ToolConfiguration? = nil,
        guardrailConfig: Amazon.BedrockRuntime.GuardrailStreamConfiguration? = nil,
        projectIdentifier: String? = nil,
        additionalModelRequestFields: JSON? = nil,
        promptVariables: [String: Amazon.BedrockRuntime.PromptVariableValues]? = nil,
        additionalModelResponseFieldPaths: [String]? = nil,
        requestMetadata: [String: String]? = nil,
        performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration? = nil,
        serviceTier: Amazon.BedrockRuntime.ServiceTier? = nil,
        outputConfig: Amazon.BedrockRuntime.OutputConfig? = nil
    ) async throws(Amazon.BedrockRuntime.Failure) -> Async.Sequence.Witness<Amazon.BedrockRuntime.ConverseStreamOutput, Amazon.BedrockRuntime.Failure> {
        try await self.contract.modelValue.converseStream(
            modelId: self.modelId,
            AmazonBedrockRuntimeContracts.API.ModelValue.Request.ConverseStream(
                messages: messages,
                system: system,
                inferenceConfig: inferenceConfig,
                toolConfig: toolConfig,
                guardrailConfig: guardrailConfig,
                projectIdentifier: projectIdentifier,
                additionalModelRequestFields: additionalModelRequestFields,
                promptVariables: promptVariables,
                additionalModelResponseFieldPaths: additionalModelResponseFieldPaths,
                requestMetadata: requestMetadata,
                performanceConfig: performanceConfig,
                serviceTier: serviceTier,
                outputConfig: outputConfig
            )
        )
    }

    public func countTokens(input: Amazon.BedrockRuntime.CountTokensInput) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.CountTokensResponse {
        try await self.contract.modelValue.countTokens(modelId: self.modelId, AmazonBedrockRuntimeContracts.API.ModelValue.Request.CountTokens(input: input))
    }

    public func invokeModel(_ headers: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders, _ request: HTTP.Body.Media) async throws(Amazon.BedrockRuntime.Failure) -> [Byte] {
        try await self.contract.modelValue.invokeModel(modelId: self.modelId, headers, request).body
    }

    public func invokeModelWithResponseStream(
        _ headers: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Amazon.BedrockRuntime.Failure) -> Async.Sequence.Witness<Amazon.BedrockRuntime.ResponseStream, Amazon.BedrockRuntime.Failure> {
        try await self.contract.modelValue.invokeModelWithResponseStream(modelId: self.modelId, headers, request).body
    }

    public func invokeModelReply(
        _ headers: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Amazon.BedrockRuntime.Failure) -> HTTP.Reply.Message<AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders, [Byte]> {
        try await self.contract.modelValue.invokeModel(modelId: self.modelId, headers, request)
    }

    public func invokeModelWithResponseStreamReply(
        _ headers: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Amazon.BedrockRuntime.Failure)
        -> HTTP.Reply.Message<
            AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders,
            Async.Sequence.Witness<Amazon.BedrockRuntime.ResponseStream, Amazon.BedrockRuntime.Failure>
        >
    {
        try await self.contract.modelValue.invokeModelWithResponseStream(modelId: self.modelId, headers, request)
    }
}

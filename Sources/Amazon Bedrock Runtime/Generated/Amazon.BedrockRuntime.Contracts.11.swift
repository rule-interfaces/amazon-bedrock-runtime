public import Amazon_BedrockRuntime_Types
public import Coder
public import IETF_RFC_3339
public import JSON

extension Amazon.BedrockRuntime.Path {
    public struct AsyncInvoke: Sendable {
        package let contract: AmazonBedrockRuntimeContracts.API
    }
}

extension Amazon.BedrockRuntime.Path {
    public var asyncInvoke: Amazon.BedrockRuntime.Path.AsyncInvoke { .init(contract: contract) }
}

extension Amazon.BedrockRuntime.Path.AsyncInvoke {
    public func listAsyncInvokes(
        submitTimeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        submitTimeBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        statusEquals: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.StatusEquals? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        sortBy: String? = nil,
        sortOrder: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.SortOrder? = nil
    ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.ListAsyncInvokesResponse {
        try await self.contract.asyncInvoke.listAsyncInvokes(
            AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery(
                submitTimeAfter: submitTimeAfter,
                submitTimeBefore: submitTimeBefore,
                statusEquals: statusEquals,
                maxResults: maxResults,
                nextToken: nextToken,
                sortBy: sortBy,
                sortOrder: sortOrder
            )
        )
    }

    public func startAsyncInvoke(
        modelId: String,
        modelInput: JSON,
        outputDataConfig: Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig,
        clientRequestToken: String? = nil,
        tags: [Amazon.BedrockRuntime.Tag]? = nil
    ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.StartAsyncInvokeResponse {
        try await self.contract.asyncInvoke.startAsyncInvoke(
            AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.StartAsyncInvoke(
                modelId: modelId,
                modelInput: modelInput,
                outputDataConfig: outputDataConfig,
                clientRequestToken: clientRequestToken,
                tags: tags
            )
        )
    }
}

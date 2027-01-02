# amazon-bedrock-runtime

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon Bedrock Runtime: the whole API of the service, generated from Amazon's own model

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-bedrock-runtime", branch: "main")`
- `.product(name: "Amazon Bedrock Runtime", package: "amazon-bedrock-runtime")`
- `.product(name: "Amazon Bedrock Runtime HTTP Client", package: "amazon-bedrock-runtime")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Bedrock Runtime Test Support", package: "amazon-bedrock-runtime")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Amazon Bedrock Runtime Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.BedrockRuntime.client(credential:region:now:over:)` signs each call.

A type that holds a prompt, a model's input or other content Amazon's model calls sensitive prints `hidden` in its place, and so does a call whose whole body is a prompt. A failure holds no part of a reply it could not read. The bytes a model answers with in `invokeModel`, once given, print as any bytes, also within the reply of `invokeModelReply`: do not log them.

## Products

- `Amazon Bedrock Runtime` (library)
- `Amazon Bedrock Runtime HTTP Client` (library)
- `Amazon Bedrock Runtime Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_BedrockRuntime_Types

- `Amazon.BedrockRuntime` (enum)
- `Amazon.BedrockRuntime.Alternatives` (struct)
- `Amazon.BedrockRuntime.Alternatives.Buffer` (typealias)
- `Amazon.BedrockRuntime.Alternatives.Failure` (typealias)
- `Amazon.BedrockRuntime.Alternatives.Input` (typealias)
- `Amazon.BedrockRuntime.AppliedGuardrailDetails` (struct)
- `Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOrigin` (enum)
- `Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOwnership` (enum)
- `Amazon.BedrockRuntime.ApplyGuardrailResponse` (struct)
- `Amazon.BedrockRuntime.ApplyGuardrailResponse.Action` (enum)
- `Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig` (enum)
- `Amazon.BedrockRuntime.AsyncInvokeS3OutputDataConfig` (struct)
- `Amazon.BedrockRuntime.AsyncInvokeSummary` (struct)
- `Amazon.BedrockRuntime.AsyncInvokeSummary.Status` (enum)
- `Amazon.BedrockRuntime.AudioBlock` (struct)
- `Amazon.BedrockRuntime.AudioBlock.Format` (enum)
- `Amazon.BedrockRuntime.AudioSource` (enum)
- `Amazon.BedrockRuntime.CacheDetail` (struct)
- `Amazon.BedrockRuntime.CacheDetail.Ttl` (enum)
- `Amazon.BedrockRuntime.CachePointBlock` (struct)
- `Amazon.BedrockRuntime.CachePointBlock.Ttl` (enum)
- `Amazon.BedrockRuntime.CachePointBlock.TypeValue` (enum)
- `Amazon.BedrockRuntime.Citation` (struct)
- `Amazon.BedrockRuntime.CitationGeneratedContent` (enum)
- `Amazon.BedrockRuntime.CitationLocation` (enum)
- `Amazon.BedrockRuntime.CitationSourceContent` (enum)
- `Amazon.BedrockRuntime.CitationSourceContentDelta` (struct)
- `Amazon.BedrockRuntime.CitationsConfig` (struct)
- `Amazon.BedrockRuntime.CitationsContentBlock` (struct)
- `Amazon.BedrockRuntime.CitationsDelta` (struct)
- `Amazon.BedrockRuntime.ContentBlock` (enum)
- `Amazon.BedrockRuntime.ContentBlockDelta` (enum)
- `Amazon.BedrockRuntime.ContentBlockDeltaEvent` (struct)
- `Amazon.BedrockRuntime.ContentBlockStart` (enum)
- `Amazon.BedrockRuntime.ContentBlockStartEvent` (struct)
- `Amazon.BedrockRuntime.ContentBlockStopEvent` (struct)
- `Amazon.BedrockRuntime.ConverseMetrics` (struct)
- `Amazon.BedrockRuntime.ConverseOutput` (enum)
- `Amazon.BedrockRuntime.ConverseResponse` (struct)
- `Amazon.BedrockRuntime.ConverseResponse.StopReason` (enum)
- `Amazon.BedrockRuntime.ConverseStreamMetadataEvent` (struct)
- `Amazon.BedrockRuntime.ConverseStreamMetrics` (struct)
- `Amazon.BedrockRuntime.ConverseStreamOutput` (enum)
- `Amazon.BedrockRuntime.ConverseStreamTrace` (struct)
- `Amazon.BedrockRuntime.ConverseTokensRequest` (struct)
- `Amazon.BedrockRuntime.ConverseTrace` (struct)
- `Amazon.BedrockRuntime.CountTokensInput` (enum)
- `Amazon.BedrockRuntime.CountTokensResponse` (struct)
- `Amazon.BedrockRuntime.DocumentBlock` (struct)
- `Amazon.BedrockRuntime.DocumentBlock.Format` (enum)
- `Amazon.BedrockRuntime.DocumentCharLocation` (struct)
- `Amazon.BedrockRuntime.DocumentChunkLocation` (struct)
- `Amazon.BedrockRuntime.DocumentContentBlock` (enum)
- `Amazon.BedrockRuntime.DocumentPageLocation` (struct)
- `Amazon.BedrockRuntime.DocumentSource` (enum)
- `Amazon.BedrockRuntime.ErrorBlock` (struct)
- `Amazon.BedrockRuntime.Failure` (enum)
- `Amazon.BedrockRuntime.Failure.Reason` (struct)
- `Amazon.BedrockRuntime.Failure.Refusal` (struct)
- `Amazon.BedrockRuntime.Failure.Refusal.Body` (typealias)
- `Amazon.BedrockRuntime.Failure.Refusal.Buffer` (typealias)
- `Amazon.BedrockRuntime.Failure.Refusal.Failure` (typealias)
- `Amazon.BedrockRuntime.Failure.Refusal.Input` (typealias)
- `Amazon.BedrockRuntime.Failure.Refusal.Output` (typealias)
- `Amazon.BedrockRuntime.GetAsyncInvokeResponse` (struct)
- `Amazon.BedrockRuntime.GetAsyncInvokeResponse.Status` (enum)
- `Amazon.BedrockRuntime.GuardrailAssessment` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningFinding` (enum)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningImpossibleFinding` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningInputTextReference` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningInvalidFinding` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningLogicWarning.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningPolicyAssessment` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningRule` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningSatisfiableFinding` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningScenario` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslation` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslationAmbiguousFinding` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningTranslationOption` (struct)
- `Amazon.BedrockRuntime.GuardrailAutomatedReasoningValidFinding` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksConfig` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksContentBlock` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksContentFilterCategoryConfig.Category` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksContentFilterConfig` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksContentFilterResult` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksContentFilterResultEntry.Category` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksContentFilterUsage` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksMessage` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksMessage.Role` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksPromptAttackCategoryConfig` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksPromptAttackCategoryConfig.Category` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksPromptAttackConfig` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksPromptAttackResult` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksPromptAttackResultEntry.Category` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksPromptAttackUsage` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksResults` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationConfig` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationEntityConfig` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationEntityConfig.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationResult` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationResultEntry` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationResultEntry.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailChecksSensitiveInformationUsage` (struct)
- `Amazon.BedrockRuntime.GuardrailChecksUsageResults` (struct)
- `Amazon.BedrockRuntime.GuardrailConfiguration` (struct)
- `Amazon.BedrockRuntime.GuardrailConfiguration.Trace` (enum)
- `Amazon.BedrockRuntime.GuardrailContentBlock` (enum)
- `Amazon.BedrockRuntime.GuardrailContentFilter` (struct)
- `Amazon.BedrockRuntime.GuardrailContentFilter.Action` (enum)
- `Amazon.BedrockRuntime.GuardrailContentFilter.Confidence` (enum)
- `Amazon.BedrockRuntime.GuardrailContentFilter.FilterStrength` (enum)
- `Amazon.BedrockRuntime.GuardrailContentFilter.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailContentPolicyAssessment` (struct)
- `Amazon.BedrockRuntime.GuardrailContextualGroundingFilter` (struct)
- `Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.Action` (enum)
- `Amazon.BedrockRuntime.GuardrailContextualGroundingFilter.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailContextualGroundingPolicyAssessment` (struct)
- `Amazon.BedrockRuntime.GuardrailConverseContentBlock` (enum)
- `Amazon.BedrockRuntime.GuardrailConverseImageBlock` (struct)
- `Amazon.BedrockRuntime.GuardrailConverseImageBlock.Format` (enum)
- `Amazon.BedrockRuntime.GuardrailConverseImageSource` (enum)
- `Amazon.BedrockRuntime.GuardrailConverseTextBlock` (struct)
- `Amazon.BedrockRuntime.GuardrailConverseTextBlock.Qualifiers` (enum)
- `Amazon.BedrockRuntime.GuardrailCoverage` (struct)
- `Amazon.BedrockRuntime.GuardrailCustomWord` (struct)
- `Amazon.BedrockRuntime.GuardrailCustomWord.Action` (enum)
- `Amazon.BedrockRuntime.GuardrailImageBlock` (struct)
- `Amazon.BedrockRuntime.GuardrailImageBlock.Format` (enum)
- `Amazon.BedrockRuntime.GuardrailImageCoverage` (struct)
- `Amazon.BedrockRuntime.GuardrailImageSource` (enum)
- `Amazon.BedrockRuntime.GuardrailInvocationMetrics` (struct)
- `Amazon.BedrockRuntime.GuardrailManagedWord` (struct)
- `Amazon.BedrockRuntime.GuardrailManagedWord.Action` (enum)
- `Amazon.BedrockRuntime.GuardrailManagedWord.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailOutputContent` (struct)
- `Amazon.BedrockRuntime.GuardrailPiiEntityFilter` (struct)
- `Amazon.BedrockRuntime.GuardrailPiiEntityFilter.Action` (enum)
- `Amazon.BedrockRuntime.GuardrailPiiEntityFilter.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailRegexFilter` (struct)
- `Amazon.BedrockRuntime.GuardrailRegexFilter.Action` (enum)
- `Amazon.BedrockRuntime.GuardrailSensitiveInformationPolicyAssessment` (struct)
- `Amazon.BedrockRuntime.GuardrailStreamConfiguration` (struct)
- `Amazon.BedrockRuntime.GuardrailStreamConfiguration.StreamProcessingMode` (enum)
- `Amazon.BedrockRuntime.GuardrailStreamConfiguration.Trace` (enum)
- `Amazon.BedrockRuntime.GuardrailTextBlock` (struct)
- `Amazon.BedrockRuntime.GuardrailTextBlock.Qualifiers` (enum)
- `Amazon.BedrockRuntime.GuardrailTextCharactersCoverage` (struct)
- `Amazon.BedrockRuntime.GuardrailTopic` (struct)
- `Amazon.BedrockRuntime.GuardrailTopic.Action` (enum)
- `Amazon.BedrockRuntime.GuardrailTopic.TypeValue` (enum)
- `Amazon.BedrockRuntime.GuardrailTopicPolicyAssessment` (struct)
- `Amazon.BedrockRuntime.GuardrailTraceAssessment` (struct)
- `Amazon.BedrockRuntime.GuardrailUsage` (struct)
- `Amazon.BedrockRuntime.GuardrailWordPolicyAssessment` (struct)
- `Amazon.BedrockRuntime.ImageBlock` (struct)
- `Amazon.BedrockRuntime.ImageBlock.Format` (enum)
- `Amazon.BedrockRuntime.ImageBlockDelta` (struct)
- `Amazon.BedrockRuntime.ImageBlockStart` (struct)
- `Amazon.BedrockRuntime.ImageBlockStart.Format` (enum)
- `Amazon.BedrockRuntime.ImageSource` (enum)
- `Amazon.BedrockRuntime.InferenceConfiguration` (struct)
- `Amazon.BedrockRuntime.InvokeGuardrailChecksResponse` (struct)
- `Amazon.BedrockRuntime.InvokeModelTokensRequest` (struct)
- `Amazon.BedrockRuntime.JsonSchemaDefinition` (struct)
- `Amazon.BedrockRuntime.ListAsyncInvokesResponse` (struct)
- `Amazon.BedrockRuntime.Message` (struct)
- `Amazon.BedrockRuntime.Message.Role` (enum)
- `Amazon.BedrockRuntime.MessageStartEvent` (struct)
- `Amazon.BedrockRuntime.MessageStartEvent.Role` (enum)
- `Amazon.BedrockRuntime.MessageStopEvent` (struct)
- `Amazon.BedrockRuntime.MessageStopEvent.StopReason` (enum)
- `Amazon.BedrockRuntime.OutputConfig` (struct)
- `Amazon.BedrockRuntime.OutputFormat` (struct)
- `Amazon.BedrockRuntime.OutputFormat.TypeValue` (enum)
- `Amazon.BedrockRuntime.OutputFormatStructure` (enum)
- `Amazon.BedrockRuntime.PayloadPart` (struct)
- `Amazon.BedrockRuntime.PerformanceConfiguration` (struct)
- `Amazon.BedrockRuntime.PerformanceConfiguration.Latency` (enum)
- `Amazon.BedrockRuntime.PromptRouterTrace` (struct)
- `Amazon.BedrockRuntime.PromptVariableValues` (enum)
- `Amazon.BedrockRuntime.ReasoningContentBlock` (enum)
- `Amazon.BedrockRuntime.ReasoningContentBlockDelta` (enum)
- `Amazon.BedrockRuntime.ReasoningTextBlock` (struct)
- `Amazon.BedrockRuntime.ResponseStream` (enum)
- `Amazon.BedrockRuntime.S3Location` (struct)
- `Amazon.BedrockRuntime.SearchResultBlock` (struct)
- `Amazon.BedrockRuntime.SearchResultContentBlock` (struct)
- `Amazon.BedrockRuntime.SearchResultLocation` (struct)
- `Amazon.BedrockRuntime.ServiceTier` (struct)
- `Amazon.BedrockRuntime.ServiceTier.TypeValue` (enum)
- `Amazon.BedrockRuntime.SpecificToolChoice` (struct)
- `Amazon.BedrockRuntime.StartAsyncInvokeResponse` (struct)
- `Amazon.BedrockRuntime.SystemContentBlock` (enum)
- `Amazon.BedrockRuntime.SystemTool` (struct)
- `Amazon.BedrockRuntime.Tag` (struct)
- `Amazon.BedrockRuntime.TokenUsage` (struct)
- `Amazon.BedrockRuntime.Tool` (enum)
- `Amazon.BedrockRuntime.ToolAdditionBlock` (struct)
- `Amazon.BedrockRuntime.ToolChoice` (enum)
- `Amazon.BedrockRuntime.ToolConfiguration` (struct)
- `Amazon.BedrockRuntime.ToolInputSchema` (enum)
- `Amazon.BedrockRuntime.ToolReference` (struct)
- `Amazon.BedrockRuntime.ToolRemovalBlock` (struct)
- `Amazon.BedrockRuntime.ToolResultBlock` (struct)
- `Amazon.BedrockRuntime.ToolResultBlock.Status` (enum)
- `Amazon.BedrockRuntime.ToolResultBlockDelta` (enum)
- `Amazon.BedrockRuntime.ToolResultBlockStart` (struct)
- `Amazon.BedrockRuntime.ToolResultBlockStart.Status` (enum)
- `Amazon.BedrockRuntime.ToolResultContentBlock` (enum)
- `Amazon.BedrockRuntime.ToolSpecification` (struct)
- `Amazon.BedrockRuntime.ToolUseBlock` (struct)
- `Amazon.BedrockRuntime.ToolUseBlockDelta` (struct)
- `Amazon.BedrockRuntime.ToolUseBlockStart` (struct)
- `Amazon.BedrockRuntime.VideoBlock` (struct)
- `Amazon.BedrockRuntime.VideoBlock.Format` (enum)
- `Amazon.BedrockRuntime.VideoSource` (enum)
- `Amazon.BedrockRuntime.WebLocation` (struct)

### Amazon_Bedrock_Runtime

- `Amazon.BedrockRuntime.API` (typealias)
- `Amazon.BedrockRuntime.Path` (struct)
- `Amazon.BedrockRuntime.Path.AsyncInvoke` (struct)
- `Amazon.BedrockRuntime.Path.Guardrail` (struct)
- `Amazon.BedrockRuntime.Path.GuardrailChecks` (struct)
- `Amazon.BedrockRuntime.Path.GuardrailChecks.Invoke` (struct)
- `Amazon.BedrockRuntime.Path.GuardrailIdentifier` (struct)
- `Amazon.BedrockRuntime.Path.GuardrailIdentifier.GuardrailVersion` (struct)
- `Amazon.BedrockRuntime.Path.GuardrailIdentifier.Version` (struct)
- `Amazon.BedrockRuntime.Path.InvocationArn` (struct)
- `Amazon.BedrockRuntime.Path.Model` (struct)
- `Amazon.BedrockRuntime.Path.ModelStep` (struct)
- `AmazonBedrockRuntimeContracts` (enum)
- `AmazonBedrockRuntimeContracts.API` (struct)
- `AmazonBedrockRuntimeContracts.API.AsyncInvoke` (struct)
- `AmazonBedrockRuntimeContracts.API.AsyncInvoke.Interface` (protocol)
- `AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request` (enum)
- `AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery` (struct)
- `AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.SortOrder` (enum)
- `AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.StatusEquals` (enum)
- `AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.StartAsyncInvoke` (struct)
- `AmazonBedrockRuntimeContracts.API.Guardrail` (struct)
- `AmazonBedrockRuntimeContracts.API.Guardrail.Interface` (protocol)
- `AmazonBedrockRuntimeContracts.API.Guardrail.Version` (struct)
- `AmazonBedrockRuntimeContracts.API.Guardrail.Version.Interface` (protocol)
- `AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request` (enum)
- `AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail` (struct)
- `AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.OutputScope` (enum)
- `AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.Source` (enum)
- `AmazonBedrockRuntimeContracts.API.GuardrailChecks` (struct)
- `AmazonBedrockRuntimeContracts.API.GuardrailChecks.Interface` (protocol)
- `AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke` (struct)
- `AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.Interface` (protocol)
- `AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.Request` (enum)
- `AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.Request.InvokeGuardrailChecks` (struct)
- `AmazonBedrockRuntimeContracts.API.Interface` (protocol)
- `AmazonBedrockRuntimeContracts.API.ModelValue` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.ConverseStream.Part` (typealias)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Interface` (protocol)
- `AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModelWithResponseStream.Part` (typealias)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockServiceTier` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.Converse` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.ConverseStream` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.CountTokens` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockServiceTier` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockTrace` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values` (struct)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier` (enum)
- `AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockTrace` (enum)

### Amazon_Bedrock_Runtime_Test_Support

- `AmazonBedrockRuntimeContracts.API.Laws` (enum)

## Operations

### `AmazonBedrockRuntimeContracts.API.AsyncInvoke`

- `getAsyncInvoke(invocationArn:)`: `GET /async-invoke/{invocationArn}`
- `listAsyncInvokes(_:)`: `GET /async-invoke`
- `startAsyncInvoke(_:)`: `POST /async-invoke`

### `AmazonBedrockRuntimeContracts.API.Guardrail.Version`

- `applyGuardrail(guardrailIdentifier:guardrailVersion:_:)`: `POST /guardrail/{guardrailIdentifier}/version/{guardrailVersion}/apply`

### `AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke`

- `invokeGuardrailChecks(_:)`: `POST /guardrail-checks/invoke`

### `AmazonBedrockRuntimeContracts.API.ModelValue`

- `converse(modelId:_:)`: `POST /model/{modelId}/converse`
- `converseStream(modelId:_:)`: `POST /model/{modelId}/converse-stream`
- `countTokens(modelId:_:)`: `POST /model/{modelId}/count-tokens`
- `invokeModel(modelId:_:_:)`: `POST /model/{modelId}/invoke`
- `invokeModelWithResponseStream(modelId:_:_:)`: `POST /model/{modelId}/invoke-with-response-stream`

## Laws

- `Amazon.BedrockRuntime.API.Laws.reads(_:)`

## Left out

- `InvokeModelWithBidirectionalStream`: its request is itself an event stream, sent while the reply is read, and the generator writes no call with a stream in both directions.
- Amazon Bedrock API keys, which the model allows as a bearer token: requests are signed with Signature Version 4.
- The addresses of Amazon's partition in China and of its isolated regions: give `HTTP.Client.origin` an address of your own.
- Going through the pages of `listAsyncInvokes` by itself: a reply holds `nextToken`, which the next call takes.
- A noticed cut in the stream of `invokeModelWithResponseStream`: Amazon states no last event, so a stream closed between two parts ends without an error. `converseStream` throws when it ends before its `metadata` event.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/main/models/bedrock-runtime/service/2023-09-30/bedrock-runtime-2023-09-30.json). The [weekly update](.github/workflows/update.yml) copies it again. It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

# amazon-bedrock-runtime

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon Bedrock Runtime: the whole API of the service, generated from Amazon's own model

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-bedrock-runtime", branch: "main")`
- `.product(name: "Amazon Bedrock Runtime", package: "amazon-bedrock-runtime")`
- `.product(name: "Amazon Bedrock Runtime HTTP Client", package: "amazon-bedrock-runtime")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Bedrock Runtime Test Support", package: "amazon-bedrock-runtime")`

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

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 11 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/bedrock-runtime/service/2023-09-30/bedrock-runtime-2023-09-30.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon Bedrock Runtime Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.BedrockRuntime.client(credential:region:now:over:)` signs each call.

A type that holds a prompt, a model's input or other content Amazon's model calls sensitive prints `hidden` in its place, and so does a call whose whole body is a prompt. A failure holds no part of a reply it could not read. The bytes a model answers with in `invokeModel`, once given, print as any bytes, also within the reply of `invokeModelReply`: do not log them.

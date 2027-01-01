public import Amazon_BedrockRuntime_Types
public import Async_Sequence
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonBedrockRuntimeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelValue: ModelValue.Interface, Sendable {
        public protocol Interface {
            func converse(
                modelId: String,
                _ request: AmazonBedrockRuntimeContracts.API.ModelValue.Request.Converse
            ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.ConverseResponse
            func converseStream(
                modelId: String,
                _ request: AmazonBedrockRuntimeContracts.API.ModelValue.Request.ConverseStream
            ) async throws(Amazon.BedrockRuntime.Failure) -> Async.Sequence.Witness<Amazon.BedrockRuntime.ConverseStreamOutput, Amazon.BedrockRuntime.Failure>
            func countTokens(
                modelId: String,
                _ request: AmazonBedrockRuntimeContracts.API.ModelValue.Request.CountTokens
            ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.CountTokensResponse
            func invokeModel(
                modelId: String,
                _ headers: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Amazon.BedrockRuntime.Failure) -> HTTP.Reply.Message<AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders, [Byte]>
            func invokeModelWithResponseStream(
                modelId: String,
                _ headers: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Amazon.BedrockRuntime.Failure)
                -> HTTP.Reply.Message<
                    AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders,
                    Async.Sequence.Witness<Amazon.BedrockRuntime.ResponseStream, Amazon.BedrockRuntime.Failure>
                >
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue: HTTP.Interface {}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Converse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "model"
        \.modelId
        "converse"
        HTTP.Body.json(AmazonBedrockRuntimeContracts.API.ModelValue.Request.Converse.self)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.ConverseStream: HTTP.Streaming {
    public typealias Part = Amazon.BedrockRuntime.ConverseStreamOutput

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "model"
        \.modelId
        "converse-stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.amazon.eventstream"))
        HTTP.Body.json(AmazonBedrockRuntimeContracts.API.ModelValue.Request.ConverseStream.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.messages(), end: .part("event", ["metadata"])) }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.CountTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "model"
        \.modelId
        "count-tokens"
        HTTP.Body.json(AmazonBedrockRuntimeContracts.API.ModelValue.Request.CountTokens.self)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "model"
        \.modelId
        "invoke"
        HTTP.Header.record(AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders>, HTTP.Reply.Octets>,
            Amazon.BedrockRuntime.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.self), HTTP.Reply.Octets()), or: Amazon.BedrockRuntime.Failure.refusal)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModelWithResponseStream: HTTP.Headed {
    public typealias Part = Amazon.BedrockRuntime.ResponseStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "model"
        \.modelId
        "invoke-with-response-stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.amazon.eventstream"))
        HTTP.Header.record(AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var stream: HTTP.Reply.Stream { .init(.messages()) }

    public static var headers: HTTP.Header.Form<HTTP.Router.Response, AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders> {
        HTTP.Header.reply(AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.self)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue {
    public enum Request {}
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Converse: Hashable, Sendable, JSON.Coded {
        public var messages: [Amazon.BedrockRuntime.Message]?
        public var system: [Amazon.BedrockRuntime.SystemContentBlock]?
        @Named("inferenceConfig")
        public var inferenceConfig: Amazon.BedrockRuntime.InferenceConfiguration?
        @Named("toolConfig")
        public var toolConfig: Amazon.BedrockRuntime.ToolConfiguration?
        @Named("guardrailConfig")
        public var guardrailConfig: Amazon.BedrockRuntime.GuardrailConfiguration?
        @Named("projectIdentifier")
        public var projectIdentifier: String?
        @Named("additionalModelRequestFields")
        public var additionalModelRequestFields: JSON?
        @Named("promptVariables")
        public var promptVariables: [String: Amazon.BedrockRuntime.PromptVariableValues]?
        @Named("additionalModelResponseFieldPaths")
        public var additionalModelResponseFieldPaths: [String]?
        @Named("requestMetadata")
        public var requestMetadata: [String: String]?
        @Named("performanceConfig")
        public var performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration?
        @Named("serviceTier")
        public var serviceTier: Amazon.BedrockRuntime.ServiceTier?
        @Named("outputConfig")
        public var outputConfig: Amazon.BedrockRuntime.OutputConfig?

        public init(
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
        ) {
            self.messages = messages
            self.system = system
            self.inferenceConfig = inferenceConfig
            self.toolConfig = toolConfig
            self.guardrailConfig = guardrailConfig
            self.projectIdentifier = projectIdentifier
            self.additionalModelRequestFields = additionalModelRequestFields
            self.promptVariables = promptVariables
            self.additionalModelResponseFieldPaths = additionalModelResponseFieldPaths
            self.requestMetadata = requestMetadata
            self.performanceConfig = performanceConfig
            self.serviceTier = serviceTier
            self.outputConfig = outputConfig
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConverseStream: Hashable, Sendable, JSON.Coded {
        public var messages: [Amazon.BedrockRuntime.Message]?
        public var system: [Amazon.BedrockRuntime.SystemContentBlock]?
        @Named("inferenceConfig")
        public var inferenceConfig: Amazon.BedrockRuntime.InferenceConfiguration?
        @Named("toolConfig")
        public var toolConfig: Amazon.BedrockRuntime.ToolConfiguration?
        @Named("guardrailConfig")
        public var guardrailConfig: Amazon.BedrockRuntime.GuardrailStreamConfiguration?
        @Named("projectIdentifier")
        public var projectIdentifier: String?
        @Named("additionalModelRequestFields")
        public var additionalModelRequestFields: JSON?
        @Named("promptVariables")
        public var promptVariables: [String: Amazon.BedrockRuntime.PromptVariableValues]?
        @Named("additionalModelResponseFieldPaths")
        public var additionalModelResponseFieldPaths: [String]?
        @Named("requestMetadata")
        public var requestMetadata: [String: String]?
        @Named("performanceConfig")
        public var performanceConfig: Amazon.BedrockRuntime.PerformanceConfiguration?
        @Named("serviceTier")
        public var serviceTier: Amazon.BedrockRuntime.ServiceTier?
        @Named("outputConfig")
        public var outputConfig: Amazon.BedrockRuntime.OutputConfig?

        public init(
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
        ) {
            self.messages = messages
            self.system = system
            self.inferenceConfig = inferenceConfig
            self.toolConfig = toolConfig
            self.guardrailConfig = guardrailConfig
            self.projectIdentifier = projectIdentifier
            self.additionalModelRequestFields = additionalModelRequestFields
            self.promptVariables = promptVariables
            self.additionalModelResponseFieldPaths = additionalModelResponseFieldPaths
            self.requestMetadata = requestMetadata
            self.performanceConfig = performanceConfig
            self.serviceTier = serviceTier
            self.outputConfig = outputConfig
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountTokens: Hashable, Sendable, JSON.Coded {
        public var input: Amazon.BedrockRuntime.CountTokensInput

        public init(input: Amazon.BedrockRuntime.CountTokensInput) {
            self.input = input
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request {
    public struct InvokeModelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockTrace?
        public var xAmznBedrockGuardrailIdentifier: String?
        public var xAmznBedrockGuardrailVersion: String?
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockServiceTier?
        public var xAmznBedrockRequestMetadata: String?
        public var xAmznBedrockProjectIdentifier: String?

        public init(
            xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockTrace? = nil,
            xAmznBedrockGuardrailIdentifier: String? = nil,
            xAmznBedrockGuardrailVersion: String? = nil,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockServiceTier? = nil,
            xAmznBedrockRequestMetadata: String? = nil,
            xAmznBedrockProjectIdentifier: String? = nil
        ) {
            self.xAmznBedrockTrace = xAmznBedrockTrace
            self.xAmznBedrockGuardrailIdentifier = xAmznBedrockGuardrailIdentifier
            self.xAmznBedrockGuardrailVersion = xAmznBedrockGuardrailVersion
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
            self.xAmznBedrockRequestMetadata = xAmznBedrockRequestMetadata
            self.xAmznBedrockProjectIdentifier = xAmznBedrockProjectIdentifier
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request {
    public struct InvokeModelWithResponseStreamHeaders: Hashable, HTTP.Header.Record {
        public var xAmznBedrockAccept: String?
        public var xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockTrace?
        public var xAmznBedrockGuardrailIdentifier: String?
        public var xAmznBedrockGuardrailVersion: String?
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier?
        public var xAmznBedrockRequestMetadata: String?
        public var xAmznBedrockProjectIdentifier: String?

        public init(
            xAmznBedrockAccept: String? = nil,
            xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockTrace? = nil,
            xAmznBedrockGuardrailIdentifier: String? = nil,
            xAmznBedrockGuardrailVersion: String? = nil,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier? = nil,
            xAmznBedrockRequestMetadata: String? = nil,
            xAmznBedrockProjectIdentifier: String? = nil
        ) {
            self.xAmznBedrockAccept = xAmznBedrockAccept
            self.xAmznBedrockTrace = xAmznBedrockTrace
            self.xAmznBedrockGuardrailIdentifier = xAmznBedrockGuardrailIdentifier
            self.xAmznBedrockGuardrailVersion = xAmznBedrockGuardrailVersion
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
            self.xAmznBedrockRequestMetadata = xAmznBedrockRequestMetadata
            self.xAmznBedrockProjectIdentifier = xAmznBedrockProjectIdentifier
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue {
    public enum Reply {}
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply {
    public struct InvokeModelHeaders: Hashable, HTTP.Header.Record {
        public var contentType: String
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockServiceTier?

        public init(
            contentType: String,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockServiceTier? = nil
        ) {
            self.contentType = contentType
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply {
    public struct InvokeModelWithResponseStreamHeaders: Hashable, HTTP.Header.Record {
        public var xAmznBedrockContentType: String
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier?

        public init(
            xAmznBedrockContentType: String,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier? = nil
        ) {
            self.xAmznBedrockContentType = xAmznBedrockContentType
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.Converse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "messages": messages as Any,
                "system": system as Any,
                "inferenceConfig": inferenceConfig as Any,
                "toolConfig": toolConfig as Any,
                "guardrailConfig": guardrailConfig as Any,
                "projectIdentifier": projectIdentifier as Any,
                "additionalModelRequestFields": additionalModelRequestFields as Any,
                "promptVariables": promptVariables.map { _ in "hidden" } as Any,
                "additionalModelResponseFieldPaths": additionalModelResponseFieldPaths as Any,
                "requestMetadata": requestMetadata.map { _ in "hidden" } as Any,
                "performanceConfig": performanceConfig as Any,
                "serviceTier": serviceTier as Any,
                "outputConfig": outputConfig as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.ConverseStream: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "messages": messages as Any,
                "system": system as Any,
                "inferenceConfig": inferenceConfig as Any,
                "toolConfig": toolConfig as Any,
                "guardrailConfig": guardrailConfig as Any,
                "projectIdentifier": projectIdentifier as Any,
                "additionalModelRequestFields": additionalModelRequestFields as Any,
                "promptVariables": promptVariables.map { _ in "hidden" } as Any,
                "additionalModelResponseFieldPaths": additionalModelResponseFieldPaths as Any,
                "requestMetadata": requestMetadata.map { _ in "hidden" } as Any,
                "performanceConfig": performanceConfig as Any,
                "serviceTier": serviceTier as Any,
                "outputConfig": outputConfig as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockTrace {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockServiceTier {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values {
    public enum XAmznBedrockTrace: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled = "ENABLED"
        case disabled = "DISABLED"
        case enabledFull = "ENABLED_FULL"
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values {
    public enum XAmznBedrockPerformanceConfigLatency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case optimized
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values {
    public enum XAmznBedrockServiceTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case priority
        case `default`
        case flex
        case reserved
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "xAmznBedrockTrace": xAmznBedrockTrace as Any,
                "xAmznBedrockGuardrailIdentifier": xAmznBedrockGuardrailIdentifier as Any,
                "xAmznBedrockGuardrailVersion": xAmznBedrockGuardrailVersion as Any,
                "xAmznBedrockPerformanceConfigLatency": xAmznBedrockPerformanceConfigLatency as Any,
                "xAmznBedrockServiceTier": xAmznBedrockServiceTier as Any,
                "xAmznBedrockRequestMetadata": xAmznBedrockRequestMetadata.map { _ in "hidden" } as Any,
                "xAmznBedrockProjectIdentifier": xAmznBedrockProjectIdentifier as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders {
    public static var names: [String] {
        [
            "X-Amzn-Bedrock-Trace",
            "X-Amzn-Bedrock-GuardrailIdentifier",
            "X-Amzn-Bedrock-GuardrailVersion",
            "X-Amzn-Bedrock-PerformanceConfig-Latency",
            "X-Amzn-Bedrock-Service-Tier",
            "X-Amzn-Bedrock-Request-Metadata",
            "X-Amzn-Bedrock-ProjectIdentifier",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            xAmznBedrockTrace: values.xAmznBedrockTrace,
            xAmznBedrockGuardrailIdentifier: values.xAmznBedrockGuardrailIdentifier,
            xAmznBedrockGuardrailVersion: values.xAmznBedrockGuardrailVersion,
            xAmznBedrockPerformanceConfigLatency: values.xAmznBedrockPerformanceConfigLatency,
            xAmznBedrockServiceTier: values.xAmznBedrockServiceTier,
            xAmznBedrockRequestMetadata: values.xAmznBedrockRequestMetadata,
            xAmznBedrockProjectIdentifier: values.xAmznBedrockProjectIdentifier
        )
    }

    public var values: Values {
        .init(
            xAmznBedrockTrace: xAmznBedrockTrace,
            xAmznBedrockGuardrailIdentifier: xAmznBedrockGuardrailIdentifier,
            xAmznBedrockGuardrailVersion: xAmznBedrockGuardrailVersion,
            xAmznBedrockPerformanceConfigLatency: xAmznBedrockPerformanceConfigLatency,
            xAmznBedrockServiceTier: xAmznBedrockServiceTier,
            xAmznBedrockRequestMetadata: xAmznBedrockRequestMetadata,
            xAmznBedrockProjectIdentifier: xAmznBedrockProjectIdentifier
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Amzn-Bedrock-Trace")
        public var xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockTrace?
        @Named("X-Amzn-Bedrock-GuardrailIdentifier")
        public var xAmznBedrockGuardrailIdentifier: String?
        @Named("X-Amzn-Bedrock-GuardrailVersion")
        public var xAmznBedrockGuardrailVersion: String?
        @Named("X-Amzn-Bedrock-PerformanceConfig-Latency")
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        @Named("X-Amzn-Bedrock-Service-Tier")
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockServiceTier?
        @Named("X-Amzn-Bedrock-Request-Metadata")
        public var xAmznBedrockRequestMetadata: String?
        @Named("X-Amzn-Bedrock-ProjectIdentifier")
        public var xAmznBedrockProjectIdentifier: String?

        public init(
            xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockTrace? = nil,
            xAmznBedrockGuardrailIdentifier: String? = nil,
            xAmznBedrockGuardrailVersion: String? = nil,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders.Values.XAmznBedrockServiceTier? = nil,
            xAmznBedrockRequestMetadata: String? = nil,
            xAmznBedrockProjectIdentifier: String? = nil
        ) {
            self.xAmznBedrockTrace = xAmznBedrockTrace
            self.xAmznBedrockGuardrailIdentifier = xAmznBedrockGuardrailIdentifier
            self.xAmznBedrockGuardrailVersion = xAmznBedrockGuardrailVersion
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
            self.xAmznBedrockRequestMetadata = xAmznBedrockRequestMetadata
            self.xAmznBedrockProjectIdentifier = xAmznBedrockProjectIdentifier
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "xAmznBedrockTrace": xAmznBedrockTrace as Any,
                "xAmznBedrockGuardrailIdentifier": xAmznBedrockGuardrailIdentifier as Any,
                "xAmznBedrockGuardrailVersion": xAmznBedrockGuardrailVersion as Any,
                "xAmznBedrockPerformanceConfigLatency": xAmznBedrockPerformanceConfigLatency as Any,
                "xAmznBedrockServiceTier": xAmznBedrockServiceTier as Any,
                "xAmznBedrockRequestMetadata": xAmznBedrockRequestMetadata.map { _ in "hidden" } as Any,
                "xAmznBedrockProjectIdentifier": xAmznBedrockProjectIdentifier as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "optimized": .optimized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .optimized: "optimized"
        case .other(let value): value
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "priority": .priority
            case "default": .`default`
            case "flex": .flex
            case "reserved": .reserved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .priority: "priority"
        case .`default`: "default"
        case .flex: "flex"
        case .reserved: "reserved"
        case .other(let value): value
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values {
    public enum XAmznBedrockPerformanceConfigLatency: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case optimized
        case other(String)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values {
    public enum XAmznBedrockServiceTier: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case priority
        case `default`
        case flex
        case reserved
        case other(String)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders {
    public static var names: [String] { ["X-Amzn-Bedrock-PerformanceConfig-Latency", "X-Amzn-Bedrock-Service-Tier", "Content-Type"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType, xAmznBedrockPerformanceConfigLatency: values.xAmznBedrockPerformanceConfigLatency, xAmznBedrockServiceTier: values.xAmznBedrockServiceTier)
    }

    public var values: Values { .init(contentType: contentType, xAmznBedrockPerformanceConfigLatency: xAmznBedrockPerformanceConfigLatency, xAmznBedrockServiceTier: xAmznBedrockServiceTier) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Type")
        public var contentType: String
        @Named("X-Amzn-Bedrock-PerformanceConfig-Latency")
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        @Named("X-Amzn-Bedrock-Service-Tier")
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockServiceTier?

        public init(
            contentType: String,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelHeaders.Values.XAmznBedrockServiceTier? = nil
        ) {
            self.contentType = contentType
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockTrace {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values {
    public enum XAmznBedrockTrace: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled = "ENABLED"
        case disabled = "DISABLED"
        case enabledFull = "ENABLED_FULL"
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values {
    public enum XAmznBedrockPerformanceConfigLatency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case optimized
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values {
    public enum XAmznBedrockServiceTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case priority
        case `default`
        case flex
        case reserved
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "xAmznBedrockAccept": xAmznBedrockAccept as Any,
                "xAmznBedrockTrace": xAmznBedrockTrace as Any,
                "xAmznBedrockGuardrailIdentifier": xAmznBedrockGuardrailIdentifier as Any,
                "xAmznBedrockGuardrailVersion": xAmznBedrockGuardrailVersion as Any,
                "xAmznBedrockPerformanceConfigLatency": xAmznBedrockPerformanceConfigLatency as Any,
                "xAmznBedrockServiceTier": xAmznBedrockServiceTier as Any,
                "xAmznBedrockRequestMetadata": xAmznBedrockRequestMetadata.map { _ in "hidden" } as Any,
                "xAmznBedrockProjectIdentifier": xAmznBedrockProjectIdentifier as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders {
    public static var names: [String] {
        [
            "X-Amzn-Bedrock-Accept",
            "X-Amzn-Bedrock-Trace",
            "X-Amzn-Bedrock-GuardrailIdentifier",
            "X-Amzn-Bedrock-GuardrailVersion",
            "X-Amzn-Bedrock-PerformanceConfig-Latency",
            "X-Amzn-Bedrock-Service-Tier",
            "X-Amzn-Bedrock-Request-Metadata",
            "X-Amzn-Bedrock-ProjectIdentifier",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            xAmznBedrockAccept: values.xAmznBedrockAccept,
            xAmznBedrockTrace: values.xAmznBedrockTrace,
            xAmznBedrockGuardrailIdentifier: values.xAmznBedrockGuardrailIdentifier,
            xAmznBedrockGuardrailVersion: values.xAmznBedrockGuardrailVersion,
            xAmznBedrockPerformanceConfigLatency: values.xAmznBedrockPerformanceConfigLatency,
            xAmznBedrockServiceTier: values.xAmznBedrockServiceTier,
            xAmznBedrockRequestMetadata: values.xAmznBedrockRequestMetadata,
            xAmznBedrockProjectIdentifier: values.xAmznBedrockProjectIdentifier
        )
    }

    public var values: Values {
        .init(
            xAmznBedrockAccept: xAmznBedrockAccept,
            xAmznBedrockTrace: xAmznBedrockTrace,
            xAmznBedrockGuardrailIdentifier: xAmznBedrockGuardrailIdentifier,
            xAmznBedrockGuardrailVersion: xAmznBedrockGuardrailVersion,
            xAmznBedrockPerformanceConfigLatency: xAmznBedrockPerformanceConfigLatency,
            xAmznBedrockServiceTier: xAmznBedrockServiceTier,
            xAmznBedrockRequestMetadata: xAmznBedrockRequestMetadata,
            xAmznBedrockProjectIdentifier: xAmznBedrockProjectIdentifier
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Amzn-Bedrock-Accept")
        public var xAmznBedrockAccept: String?
        @Named("X-Amzn-Bedrock-Trace")
        public var xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockTrace?
        @Named("X-Amzn-Bedrock-GuardrailIdentifier")
        public var xAmznBedrockGuardrailIdentifier: String?
        @Named("X-Amzn-Bedrock-GuardrailVersion")
        public var xAmznBedrockGuardrailVersion: String?
        @Named("X-Amzn-Bedrock-PerformanceConfig-Latency")
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        @Named("X-Amzn-Bedrock-Service-Tier")
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier?
        @Named("X-Amzn-Bedrock-Request-Metadata")
        public var xAmznBedrockRequestMetadata: String?
        @Named("X-Amzn-Bedrock-ProjectIdentifier")
        public var xAmznBedrockProjectIdentifier: String?

        public init(
            xAmznBedrockAccept: String? = nil,
            xAmznBedrockTrace: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockTrace? = nil,
            xAmznBedrockGuardrailIdentifier: String? = nil,
            xAmznBedrockGuardrailVersion: String? = nil,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier? = nil,
            xAmznBedrockRequestMetadata: String? = nil,
            xAmznBedrockProjectIdentifier: String? = nil
        ) {
            self.xAmznBedrockAccept = xAmznBedrockAccept
            self.xAmznBedrockTrace = xAmznBedrockTrace
            self.xAmznBedrockGuardrailIdentifier = xAmznBedrockGuardrailIdentifier
            self.xAmznBedrockGuardrailVersion = xAmznBedrockGuardrailVersion
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
            self.xAmznBedrockRequestMetadata = xAmznBedrockRequestMetadata
            self.xAmznBedrockProjectIdentifier = xAmznBedrockProjectIdentifier
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Request.InvokeModelWithResponseStreamHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "xAmznBedrockAccept": xAmznBedrockAccept as Any,
                "xAmznBedrockTrace": xAmznBedrockTrace as Any,
                "xAmznBedrockGuardrailIdentifier": xAmznBedrockGuardrailIdentifier as Any,
                "xAmznBedrockGuardrailVersion": xAmznBedrockGuardrailVersion as Any,
                "xAmznBedrockPerformanceConfigLatency": xAmznBedrockPerformanceConfigLatency as Any,
                "xAmznBedrockServiceTier": xAmznBedrockServiceTier as Any,
                "xAmznBedrockRequestMetadata": xAmznBedrockRequestMetadata.map { _ in "hidden" } as Any,
                "xAmznBedrockProjectIdentifier": xAmznBedrockProjectIdentifier as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "optimized": .optimized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .optimized: "optimized"
        case .other(let value): value
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "priority": .priority
            case "default": .`default`
            case "flex": .flex
            case "reserved": .reserved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .priority: "priority"
        case .`default`: "default"
        case .flex: "flex"
        case .reserved: "reserved"
        case .other(let value): value
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values {
    public enum XAmznBedrockPerformanceConfigLatency: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case optimized
        case other(String)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values {
    public enum XAmznBedrockServiceTier: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case priority
        case `default`
        case flex
        case reserved
        case other(String)
    }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders {
    public static var names: [String] { ["X-Amzn-Bedrock-Content-Type", "X-Amzn-Bedrock-PerformanceConfig-Latency", "X-Amzn-Bedrock-Service-Tier"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            xAmznBedrockContentType: values.xAmznBedrockContentType,
            xAmznBedrockPerformanceConfigLatency: values.xAmznBedrockPerformanceConfigLatency,
            xAmznBedrockServiceTier: values.xAmznBedrockServiceTier
        )
    }

    public var values: Values {
        .init(xAmznBedrockContentType: xAmznBedrockContentType, xAmznBedrockPerformanceConfigLatency: xAmznBedrockPerformanceConfigLatency, xAmznBedrockServiceTier: xAmznBedrockServiceTier)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Amzn-Bedrock-Content-Type")
        public var xAmznBedrockContentType: String
        @Named("X-Amzn-Bedrock-PerformanceConfig-Latency")
        public var xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency?
        @Named("X-Amzn-Bedrock-Service-Tier")
        public var xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier?

        public init(
            xAmznBedrockContentType: String,
            xAmznBedrockPerformanceConfigLatency: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockPerformanceConfigLatency? = nil,
            xAmznBedrockServiceTier: AmazonBedrockRuntimeContracts.API.ModelValue.Reply.InvokeModelWithResponseStreamHeaders.Values.XAmznBedrockServiceTier? = nil
        ) {
            self.xAmznBedrockContentType = xAmznBedrockContentType
            self.xAmznBedrockPerformanceConfigLatency = xAmznBedrockPerformanceConfigLatency
            self.xAmznBedrockServiceTier = xAmznBedrockServiceTier
        }
    }
}

public import Amazon_BedrockRuntime_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonBedrockRuntimeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AsyncInvoke: AsyncInvoke.Interface, Sendable {
        public protocol Interface {
            func getAsyncInvoke(invocationArn: String) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.GetAsyncInvokeResponse
            func listAsyncInvokes(
                _ query: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery
            ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.ListAsyncInvokesResponse
            func startAsyncInvoke(
                _ request: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.StartAsyncInvoke
            ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.StartAsyncInvokeResponse
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke: HTTP.Interface {}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.GetAsyncInvoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "async-invoke"
        \.invocationArn
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.ListAsyncInvokes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "async-invoke"
        HTTP.Query.form(AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.self)
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.StartAsyncInvoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "async-invoke"
        HTTP.Body.json(AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.StartAsyncInvoke.self)
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke {
    public enum Request {}
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAsyncInvokesQuery: Hashable, Sendable, Form.Coded {
        @Named("submitTimeAfter")
        public var submitTimeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("submitTimeBefore")
        public var submitTimeBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("statusEquals")
        public var statusEquals: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.StatusEquals?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("sortBy")
        public var sortBy: String?
        @Named("sortOrder")
        public var sortOrder: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.SortOrder?

        public init(
            submitTimeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            submitTimeBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statusEquals: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.StatusEquals? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            sortBy: String? = nil,
            sortOrder: AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.SortOrder? = nil
        ) {
            self.submitTimeAfter = submitTimeAfter
            self.submitTimeBefore = submitTimeBefore
            self.statusEquals = statusEquals
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAsyncInvoke: Hashable, Sendable, JSON.Coded {
        @Named("modelId")
        public var modelId: String
        @Named("modelInput")
        public var modelInput: JSON
        @Named("outputDataConfig")
        public var outputDataConfig: Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig
        @Named("clientRequestToken")
        public var clientRequestToken: String?
        public var tags: [Amazon.BedrockRuntime.Tag]?

        public init(
            modelId: String,
            modelInput: JSON,
            outputDataConfig: Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig,
            clientRequestToken: String? = nil,
            tags: [Amazon.BedrockRuntime.Tag]? = nil
        ) {
            self.modelId = modelId
            self.modelInput = modelInput
            self.outputDataConfig = outputDataConfig
            self.clientRequestToken = clientRequestToken
            self.tags = tags
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.StatusEquals {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery {
    public enum StatusEquals: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "InProgress"
        case completed = "Completed"
        case failed = "Failed"
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.ListAsyncInvokesQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending = "Ascending"
        case descending = "Descending"
    }
}

extension AmazonBedrockRuntimeContracts.API.AsyncInvoke.Request.StartAsyncInvoke: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "modelId": modelId as Any,
                "modelInput": "hidden",
                "outputDataConfig": outputDataConfig as Any,
                "clientRequestToken": clientRequestToken as Any,
                "tags": tags as Any,
            ],
            displayStyle: .struct
        )
    }
}

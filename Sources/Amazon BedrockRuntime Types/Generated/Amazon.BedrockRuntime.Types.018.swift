public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAsyncInvokeResponse: Hashable, Sendable, JSON.Coded {
        @Named("invocationArn")
        public var invocationArn: String
        @Named("modelArn")
        public var modelArn: String
        public var status: Amazon.BedrockRuntime.GetAsyncInvokeResponse.Status
        @Named("submitTime")
        public var submitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("outputDataConfig")
        public var outputDataConfig: Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig
        @Named("clientRequestToken")
        public var clientRequestToken: String?
        @Named("failureMessage")
        public var failureMessage: String?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            invocationArn: String,
            modelArn: String,
            status: Amazon.BedrockRuntime.GetAsyncInvokeResponse.Status,
            submitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outputDataConfig: Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig,
            clientRequestToken: String? = nil,
            failureMessage: String? = nil,
            lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.invocationArn = invocationArn
            self.modelArn = modelArn
            self.status = status
            self.submitTime = submitTime
            self.outputDataConfig = outputDataConfig
            self.clientRequestToken = clientRequestToken
            self.failureMessage = failureMessage
            self.lastModifiedTime = lastModifiedTime
            self.endTime = endTime
        }
    }
}

extension Amazon.BedrockRuntime.GetAsyncInvokeResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InProgress": .inProgress
            case "Completed": .completed
            case "Failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "InProgress"
        case .completed: "Completed"
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GetAsyncInvokeResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GetAsyncInvokeResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "invocationArn": invocationArn as Any,
                "modelArn": modelArn as Any,
                "status": status as Any,
                "submitTime": submitTime as Any,
                "outputDataConfig": outputDataConfig as Any,
                "clientRequestToken": clientRequestToken as Any,
                "failureMessage": failureMessage.map { _ in "hidden" } as Any,
                "lastModifiedTime": lastModifiedTime as Any,
                "endTime": endTime as Any,
            ],
            displayStyle: .struct
        )
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncInvokeSummary: Hashable, Sendable, JSON.Coded {
        @Named("invocationArn")
        public var invocationArn: String
        @Named("modelArn")
        public var modelArn: String
        @Named("submitTime")
        public var submitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("outputDataConfig")
        public var outputDataConfig: Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig
        @Named("clientRequestToken")
        public var clientRequestToken: String?
        public var status: Amazon.BedrockRuntime.AsyncInvokeSummary.Status?
        @Named("failureMessage")
        public var failureMessage: String?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            invocationArn: String,
            modelArn: String,
            submitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outputDataConfig: Amazon.BedrockRuntime.AsyncInvokeOutputDataConfig,
            clientRequestToken: String? = nil,
            status: Amazon.BedrockRuntime.AsyncInvokeSummary.Status? = nil,
            failureMessage: String? = nil,
            lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.invocationArn = invocationArn
            self.modelArn = modelArn
            self.submitTime = submitTime
            self.outputDataConfig = outputDataConfig
            self.clientRequestToken = clientRequestToken
            self.status = status
            self.failureMessage = failureMessage
            self.lastModifiedTime = lastModifiedTime
            self.endTime = endTime
        }
    }
}

extension Amazon.BedrockRuntime.AsyncInvokeSummary.Status {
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

extension Amazon.BedrockRuntime.AsyncInvokeSummary {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}

extension Amazon.BedrockRuntime.AsyncInvokeSummary: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "invocationArn": invocationArn as Any,
                "modelArn": modelArn as Any,
                "submitTime": submitTime as Any,
                "outputDataConfig": outputDataConfig as Any,
                "clientRequestToken": clientRequestToken as Any,
                "status": status as Any,
                "failureMessage": failureMessage.map { _ in "hidden" } as Any,
                "lastModifiedTime": lastModifiedTime as Any,
                "endTime": endTime as Any,
            ],
            displayStyle: .struct
        )
    }
}

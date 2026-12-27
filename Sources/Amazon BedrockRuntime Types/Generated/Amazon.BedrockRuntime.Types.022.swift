import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAsyncInvokeResponse: Hashable, Sendable, JSON.Coded {
        @Named("invocationArn")
        public var invocationArn: String

        public init(invocationArn: String) {
            self.invocationArn = invocationArn
        }
    }
}

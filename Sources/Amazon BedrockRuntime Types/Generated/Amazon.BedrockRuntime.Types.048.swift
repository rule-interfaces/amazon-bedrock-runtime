public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvokeModelTokensRequest: Hashable, Sendable, JSON.Coded {
        public var body: IETF.RFC.`4648`.Base64.Bytes

        public init(body: IETF.RFC.`4648`.Base64.Bytes) {
            self.body = body
        }
    }
}

extension Amazon.BedrockRuntime.InvokeModelTokensRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "body": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

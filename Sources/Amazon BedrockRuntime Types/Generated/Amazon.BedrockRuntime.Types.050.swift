public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadPart: Hashable, Sendable, JSON.Coded {
        public var bytes: IETF.RFC.`4648`.Base64.Bytes?

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.bytes = bytes
        }
    }
}

extension Amazon.BedrockRuntime.PayloadPart: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bytes": bytes.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

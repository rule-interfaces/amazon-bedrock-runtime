import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3Location: Hashable, Sendable, JSON.Coded {
        public var uri: String
        @Named("bucketOwner")
        public var bucketOwner: String?

        public init(uri: String, bucketOwner: String? = nil) {
            self.uri = uri
            self.bucketOwner = bucketOwner
        }
    }
}

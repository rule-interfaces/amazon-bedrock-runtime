import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncInvokeS3OutputDataConfig: Hashable, Sendable, JSON.Coded {
        @Named("s3Uri")
        public var s3Uri: String
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("bucketOwner")
        public var bucketOwner: String?

        public init(s3Uri: String, kmsKeyId: String? = nil, bucketOwner: String? = nil) {
            self.s3Uri = s3Uri
            self.kmsKeyId = kmsKeyId
            self.bucketOwner = bucketOwner
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputConfig: Hashable, Sendable, JSON.Coded {
        @Named("textFormat")
        public var textFormat: Amazon.BedrockRuntime.OutputFormat?
        public var effort: String?

        public init(textFormat: Amazon.BedrockRuntime.OutputFormat? = nil, effort: String? = nil) {
            self.textFormat = textFormat
            self.effort = effort
        }
    }
}

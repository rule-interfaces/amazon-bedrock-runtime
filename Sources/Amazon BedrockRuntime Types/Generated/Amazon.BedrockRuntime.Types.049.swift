import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConverseTokensRequest: Hashable, Sendable, JSON.Coded {
        public var messages: [Amazon.BedrockRuntime.Message]?
        public var system: [Amazon.BedrockRuntime.SystemContentBlock]?
        @Named("toolConfig")
        public var toolConfig: Amazon.BedrockRuntime.ToolConfiguration?
        @Named("additionalModelRequestFields")
        public var additionalModelRequestFields: JSON?

        public init(
            messages: [Amazon.BedrockRuntime.Message]? = nil,
            system: [Amazon.BedrockRuntime.SystemContentBlock]? = nil,
            toolConfig: Amazon.BedrockRuntime.ToolConfiguration? = nil,
            additionalModelRequestFields: JSON? = nil
        ) {
            self.messages = messages
            self.system = system
            self.toolConfig = toolConfig
            self.additionalModelRequestFields = additionalModelRequestFields
        }
    }
}

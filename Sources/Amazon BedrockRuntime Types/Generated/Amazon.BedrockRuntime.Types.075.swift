import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResultBlock: Hashable, Sendable, JSON.Coded {
        @Named("toolUseId")
        public var toolUseId: String
        public var content: [Amazon.BedrockRuntime.ToolResultContentBlock]
        public var status: Amazon.BedrockRuntime.ToolResultBlock.Status?
        public var type: String?

        public init(toolUseId: String, content: [Amazon.BedrockRuntime.ToolResultContentBlock], status: Amazon.BedrockRuntime.ToolResultBlock.Status? = nil, type: String? = nil) {
            self.toolUseId = toolUseId
            self.content = content
            self.status = status
            self.type = type
        }
    }
}

extension Amazon.BedrockRuntime.ToolResultBlock.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.ToolResultBlock {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}

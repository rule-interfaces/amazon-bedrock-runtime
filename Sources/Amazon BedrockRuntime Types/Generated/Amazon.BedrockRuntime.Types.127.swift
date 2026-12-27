import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResultBlockStart: Hashable, Sendable, JSON.Coded {
        @Named("toolUseId")
        public var toolUseId: String
        public var type: String?
        public var status: Amazon.BedrockRuntime.ToolResultBlockStart.Status?

        public init(toolUseId: String, type: String? = nil, status: Amazon.BedrockRuntime.ToolResultBlockStart.Status? = nil) {
            self.toolUseId = toolUseId
            self.type = type
            self.status = status
        }
    }
}

extension Amazon.BedrockRuntime.ToolResultBlockStart.Status {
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

extension Amazon.BedrockRuntime.ToolResultBlockStart {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}

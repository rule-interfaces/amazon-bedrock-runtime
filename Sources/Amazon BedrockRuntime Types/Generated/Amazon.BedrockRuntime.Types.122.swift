import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolReference: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        @Named("serverName")
        public var serverName: String?

        public init(type: String? = nil, name: String? = nil, serverName: String? = nil) {
            self.type = type
            self.name = name
            self.serverName = serverName
        }
    }
}

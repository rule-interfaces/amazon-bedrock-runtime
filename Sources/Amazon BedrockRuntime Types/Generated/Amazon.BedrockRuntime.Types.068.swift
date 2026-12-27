public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailTextCharactersCoverage: Hashable, Sendable, JSON.Coded {
        public var guarded: Int32?
        public var total: Int32?

        public init(guarded: Int32? = nil, total: Int32? = nil) {
            self.guarded = guarded
            self.total = total
        }
    }
}

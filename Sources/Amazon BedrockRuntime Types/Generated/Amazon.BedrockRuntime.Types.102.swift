import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailChecksSensitiveInformationUsage: Hashable, Sendable, JSON.Coded {
        @Named("textUnits")
        public var textUnits: Int32

        public init(textUnits: Int32) {
            self.textUnits = textUnits
        }
    }
}

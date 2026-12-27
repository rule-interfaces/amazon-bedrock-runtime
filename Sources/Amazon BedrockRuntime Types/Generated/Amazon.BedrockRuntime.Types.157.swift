import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningStatement: Hashable, Sendable, JSON.Coded {
        public var logic: String?
        @Named("naturalLanguage")
        public var naturalLanguage: String?

        public init(logic: String? = nil, naturalLanguage: String? = nil) {
            self.logic = logic
            self.naturalLanguage = naturalLanguage
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailAutomatedReasoningStatement: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "logic": logic.map { _ in "hidden" } as Any,
                "naturalLanguage": naturalLanguage.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

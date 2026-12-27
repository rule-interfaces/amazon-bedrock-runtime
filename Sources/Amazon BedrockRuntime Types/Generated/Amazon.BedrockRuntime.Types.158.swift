public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailAutomatedReasoningInputTextReference: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailAutomatedReasoningInputTextReference: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "text": text.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

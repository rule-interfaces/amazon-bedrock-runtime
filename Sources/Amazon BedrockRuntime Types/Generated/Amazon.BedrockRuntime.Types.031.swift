import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailCoverage: Hashable, Sendable, JSON.Coded {
        @Named("textCharacters")
        public var textCharacters: Amazon.BedrockRuntime.GuardrailTextCharactersCoverage?
        public var images: Amazon.BedrockRuntime.GuardrailImageCoverage?

        public init(textCharacters: Amazon.BedrockRuntime.GuardrailTextCharactersCoverage? = nil, images: Amazon.BedrockRuntime.GuardrailImageCoverage? = nil) {
            self.textCharacters = textCharacters
            self.images = images
        }
    }
}

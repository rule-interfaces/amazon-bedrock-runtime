public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputFormat: Hashable, Sendable, JSON.Coded {
        public let type: Amazon.BedrockRuntime.OutputFormat.TypeValue
        public var structure: Amazon.BedrockRuntime.OutputFormatStructure

        public init(structure: Amazon.BedrockRuntime.OutputFormatStructure) {
            self.structure = structure
            self.type = .jsonSchema
        }

        private init(type: Amazon.BedrockRuntime.OutputFormat.TypeValue, structure: Amazon.BedrockRuntime.OutputFormatStructure) {
            self.type = type
            self.structure = structure
        }
    }
}

extension Amazon.BedrockRuntime.OutputFormat.TypeValue {
    public var description: String { rawValue }
}

extension Amazon.BedrockRuntime.OutputFormat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}

extension Amazon.BedrockRuntime.OutputFormat: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "structure": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

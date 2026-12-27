public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentBlock: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var source: Amazon.BedrockRuntime.DocumentSource
        public var format: Amazon.BedrockRuntime.DocumentBlock.Format?
        public var context: String?
        public var citations: Amazon.BedrockRuntime.CitationsConfig?

        public init(
            name: String,
            source: Amazon.BedrockRuntime.DocumentSource,
            format: Amazon.BedrockRuntime.DocumentBlock.Format? = nil,
            context: String? = nil,
            citations: Amazon.BedrockRuntime.CitationsConfig? = nil
        ) {
            self.name = name
            self.source = source
            self.format = format
            self.context = context
            self.citations = citations
        }
    }
}

extension Amazon.BedrockRuntime.DocumentBlock.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pdf": .pdf
            case "csv": .csv
            case "doc": .doc
            case "docx": .docx
            case "xls": .xls
            case "xlsx": .xlsx
            case "html": .html
            case "txt": .txt
            case "md": .md
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pdf: "pdf"
        case .csv: "csv"
        case .doc: "doc"
        case .docx: "docx"
        case .xls: "xls"
        case .xlsx: "xlsx"
        case .html: "html"
        case .txt: "txt"
        case .md: "md"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.DocumentBlock {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case csv
        case doc
        case docx
        case xls
        case xlsx
        case html
        case txt
        case md
        case other(String)
    }
}

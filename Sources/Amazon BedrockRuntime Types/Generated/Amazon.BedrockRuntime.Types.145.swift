public import JSON

extension Amazon.BedrockRuntime {
    public enum CitationLocation: Hashable, Sendable, JSON.Coded {
        indirect case web(Amazon.BedrockRuntime.WebLocation)
        indirect case documentChar(Amazon.BedrockRuntime.DocumentCharLocation)
        indirect case documentPage(Amazon.BedrockRuntime.DocumentPageLocation)
        indirect case documentChunk(Amazon.BedrockRuntime.DocumentChunkLocation)
        indirect case searchResultLocation(Amazon.BedrockRuntime.SearchResultLocation)
        case other(JSON)
    }
}

extension Amazon.BedrockRuntime.CitationLocation {
    public static var coder: Amazon.BedrockRuntime.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.BedrockRuntime.has(json, ["web"]) { return .web(try Amazon.BedrockRuntime.WebLocation.coder.parse(json: json["web"])) }
                if Amazon.BedrockRuntime.has(json, ["documentChar"]) { return .documentChar(try Amazon.BedrockRuntime.DocumentCharLocation.coder.parse(json: json["documentChar"])) }
                if Amazon.BedrockRuntime.has(json, ["documentPage"]) { return .documentPage(try Amazon.BedrockRuntime.DocumentPageLocation.coder.parse(json: json["documentPage"])) }
                if Amazon.BedrockRuntime.has(json, ["documentChunk"]) { return .documentChunk(try Amazon.BedrockRuntime.DocumentChunkLocation.coder.parse(json: json["documentChunk"])) }
                if Amazon.BedrockRuntime.has(json, ["searchResultLocation"]) {
                    return .searchResultLocation(try Amazon.BedrockRuntime.SearchResultLocation.coder.parse(json: json["searchResultLocation"]))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .web(let value): .object([("web", try Amazon.BedrockRuntime.WebLocation.coder.json(value))])
                case .documentChar(let value): .object([("documentChar", try Amazon.BedrockRuntime.DocumentCharLocation.coder.json(value))])
                case .documentPage(let value): .object([("documentPage", try Amazon.BedrockRuntime.DocumentPageLocation.coder.json(value))])
                case .documentChunk(let value): .object([("documentChunk", try Amazon.BedrockRuntime.DocumentChunkLocation.coder.json(value))])
                case .searchResultLocation(let value): .object([("searchResultLocation", try Amazon.BedrockRuntime.SearchResultLocation.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

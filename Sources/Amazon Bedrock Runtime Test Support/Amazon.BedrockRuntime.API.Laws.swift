public import Amazon_Bedrock_Runtime

extension Amazon.BedrockRuntime.API {
    public enum Laws {}
}

extension Amazon.BedrockRuntime.API.Laws {
    public static func reads(_ call: Amazon.BedrockRuntime.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.BedrockRuntime.API.router)
    }
}

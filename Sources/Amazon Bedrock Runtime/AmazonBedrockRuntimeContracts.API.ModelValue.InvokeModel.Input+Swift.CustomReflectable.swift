extension AmazonBedrockRuntimeContracts.API.ModelValue.InvokeModel.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(self, children: ["modelId": modelId, "headers": headers, "request": "hidden"], displayStyle: .struct)
    }
}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonBedrockRuntimeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GuardrailChecks: GuardrailChecks.Interface, Sendable {
        public protocol Interface {
            var invoke: AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke { get }
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.GuardrailChecks: HTTP.Interface {}

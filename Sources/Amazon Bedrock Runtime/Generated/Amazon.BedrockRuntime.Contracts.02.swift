public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonBedrockRuntimeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Guardrail: Guardrail.Interface, Sendable {
        public protocol Interface {
            var version: AmazonBedrockRuntimeContracts.API.Guardrail.Version { get }
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.Guardrail: HTTP.Interface {}

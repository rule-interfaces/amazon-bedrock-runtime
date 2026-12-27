public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonBedrockRuntimeContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var guardrail: AmazonBedrockRuntimeContracts.API.Guardrail { get }
            var modelValue: AmazonBedrockRuntimeContracts.API.ModelValue { get }
            var asyncInvoke: AmazonBedrockRuntimeContracts.API.AsyncInvoke { get }
            var guardrailChecks: AmazonBedrockRuntimeContracts.API.GuardrailChecks { get }
        }
    }
}

extension AmazonBedrockRuntimeContracts.API: HTTP.Interface {}

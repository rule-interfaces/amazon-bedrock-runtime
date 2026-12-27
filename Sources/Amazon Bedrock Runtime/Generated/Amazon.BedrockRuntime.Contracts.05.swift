public import Amazon_BedrockRuntime_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonBedrockRuntimeContracts.API.GuardrailChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoke: Invoke.Interface, Sendable {
        public protocol Interface {
            func invokeGuardrailChecks(
                _ request: AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.Request.InvokeGuardrailChecks
            ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.InvokeGuardrailChecksResponse
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke: HTTP.Interface {}

extension AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.InvokeGuardrailChecks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "guardrail-checks/invoke"
        HTTP.Body.json(AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.Request.InvokeGuardrailChecks.self)
    }
}

extension AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke {
    public enum Request {}
}

extension AmazonBedrockRuntimeContracts.API.GuardrailChecks.Invoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvokeGuardrailChecks: Hashable, Sendable, JSON.Coded {
        public var messages: [Amazon.BedrockRuntime.GuardrailChecksMessage]
        public var checks: Amazon.BedrockRuntime.GuardrailChecksConfig

        public init(messages: [Amazon.BedrockRuntime.GuardrailChecksMessage], checks: Amazon.BedrockRuntime.GuardrailChecksConfig) {
            self.messages = messages
            self.checks = checks
        }
    }
}

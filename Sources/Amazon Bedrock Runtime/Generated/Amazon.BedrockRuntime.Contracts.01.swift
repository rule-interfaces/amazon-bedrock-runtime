public import Amazon_BedrockRuntime_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonBedrockRuntimeContracts.API.Guardrail {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func applyGuardrail(
                guardrailIdentifier: String,
                guardrailVersion: String,
                _ request: AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail
            ) async throws(Amazon.BedrockRuntime.Failure) -> Amazon.BedrockRuntime.ApplyGuardrailResponse
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version: HTTP.Interface {}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version.ApplyGuardrail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "guardrail"
        \.guardrailIdentifier
        "version"
        \.guardrailVersion
        "apply"
        HTTP.Body.json(AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.self)
    }
}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version {
    public enum Request {}
}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyGuardrail: Hashable, Sendable, JSON.Coded {
        public var source: AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.Source
        public var content: [Amazon.BedrockRuntime.GuardrailContentBlock]
        @Named("outputScope")
        public var outputScope: AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.OutputScope?

        public init(
            source: AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.Source,
            content: [Amazon.BedrockRuntime.GuardrailContentBlock],
            outputScope: AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.OutputScope? = nil
        ) {
            self.source = source
            self.content = content
            self.outputScope = outputScope
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INPUT": .input
            case "OUTPUT": .output
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .input: "INPUT"
        case .output: "OUTPUT"
        case .other(let value): value
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail.OutputScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INTERVENTIONS": .interventions
            case "FULL": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .interventions: "INTERVENTIONS"
        case .full: "FULL"
        case .other(let value): value
        }
    }
}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case input
        case output
        case other(String)
    }
}

extension AmazonBedrockRuntimeContracts.API.Guardrail.Version.Request.ApplyGuardrail {
    public enum OutputScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interventions
        case full
        case other(String)
    }
}

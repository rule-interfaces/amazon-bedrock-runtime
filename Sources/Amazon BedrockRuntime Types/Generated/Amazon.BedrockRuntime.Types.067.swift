import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedGuardrailDetails: Hashable, Sendable, JSON.Coded {
        @Named("guardrailId")
        public var guardrailId: String?
        @Named("guardrailVersion")
        public var guardrailVersion: String?
        @Named("guardrailArn")
        public var guardrailArn: String?
        @Named("guardrailOrigin")
        public var guardrailOrigin: [Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOrigin]?
        @Named("guardrailOwnership")
        public var guardrailOwnership: Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOwnership?

        public init(
            guardrailId: String? = nil,
            guardrailVersion: String? = nil,
            guardrailArn: String? = nil,
            guardrailOrigin: [Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOrigin]? = nil,
            guardrailOwnership: Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOwnership? = nil
        ) {
            self.guardrailId = guardrailId
            self.guardrailVersion = guardrailVersion
            self.guardrailArn = guardrailArn
            self.guardrailOrigin = guardrailOrigin
            self.guardrailOwnership = guardrailOwnership
        }
    }
}

extension Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOrigin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUEST": .request
            case "ACCOUNT_ENFORCED": .accountEnforced
            case "ORGANIZATION_ENFORCED": .organizationEnforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .request: "REQUEST"
        case .accountEnforced: "ACCOUNT_ENFORCED"
        case .organizationEnforced: "ORGANIZATION_ENFORCED"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.AppliedGuardrailDetails.GuardrailOwnership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF": .`self`
            case "CROSS_ACCOUNT": .crossAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "SELF"
        case .crossAccount: "CROSS_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.AppliedGuardrailDetails {
    public enum GuardrailOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case request
        case accountEnforced
        case organizationEnforced
        case other(String)
    }
}

extension Amazon.BedrockRuntime.AppliedGuardrailDetails {
    public enum GuardrailOwnership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case crossAccount
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Amazon.BedrockRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailPiiEntityFilter: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var type: Amazon.BedrockRuntime.GuardrailPiiEntityFilter.TypeValue
        public var action: Amazon.BedrockRuntime.GuardrailPiiEntityFilter.Action
        public var detected: Bool?

        public init(match: String, type: Amazon.BedrockRuntime.GuardrailPiiEntityFilter.TypeValue, action: Amazon.BedrockRuntime.GuardrailPiiEntityFilter.Action, detected: Bool? = nil) {
            self.match = match
            self.type = type
            self.action = action
            self.detected = detected
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailPiiEntityFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADDRESS": .address
            case "AGE": .age
            case "AWS_ACCESS_KEY": .awsAccessKey
            case "AWS_SECRET_KEY": .awsSecretKey
            case "CA_HEALTH_NUMBER": .caHealthNumber
            case "CA_SOCIAL_INSURANCE_NUMBER": .caSocialInsuranceNumber
            case "CREDIT_DEBIT_CARD_CVV": .creditDebitCardCvv
            case "CREDIT_DEBIT_CARD_EXPIRY": .creditDebitCardExpiry
            case "CREDIT_DEBIT_CARD_NUMBER": .creditDebitCardNumber
            case "DRIVER_ID": .driverId
            case "EMAIL": .email
            case "INTERNATIONAL_BANK_ACCOUNT_NUMBER": .internationalBankAccountNumber
            case "IP_ADDRESS": .ipAddress
            case "LICENSE_PLATE": .licensePlate
            case "MAC_ADDRESS": .macAddress
            case "NAME": .name
            case "PASSWORD": .password
            case "PHONE": .phone
            case "PIN": .pin
            case "SWIFT_CODE": .swiftCode
            case "UK_NATIONAL_HEALTH_SERVICE_NUMBER": .ukNationalHealthServiceNumber
            case "UK_NATIONAL_INSURANCE_NUMBER": .ukNationalInsuranceNumber
            case "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER": .ukUniqueTaxpayerReferenceNumber
            case "URL": .url
            case "USERNAME": .username
            case "US_BANK_ACCOUNT_NUMBER": .usBankAccountNumber
            case "US_BANK_ROUTING_NUMBER": .usBankRoutingNumber
            case "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER": .usIndividualTaxIdentificationNumber
            case "US_PASSPORT_NUMBER": .usPassportNumber
            case "US_SOCIAL_SECURITY_NUMBER": .usSocialSecurityNumber
            case "VEHICLE_IDENTIFICATION_NUMBER": .vehicleIdentificationNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .address: "ADDRESS"
        case .age: "AGE"
        case .awsAccessKey: "AWS_ACCESS_KEY"
        case .awsSecretKey: "AWS_SECRET_KEY"
        case .caHealthNumber: "CA_HEALTH_NUMBER"
        case .caSocialInsuranceNumber: "CA_SOCIAL_INSURANCE_NUMBER"
        case .creditDebitCardCvv: "CREDIT_DEBIT_CARD_CVV"
        case .creditDebitCardExpiry: "CREDIT_DEBIT_CARD_EXPIRY"
        case .creditDebitCardNumber: "CREDIT_DEBIT_CARD_NUMBER"
        case .driverId: "DRIVER_ID"
        case .email: "EMAIL"
        case .internationalBankAccountNumber: "INTERNATIONAL_BANK_ACCOUNT_NUMBER"
        case .ipAddress: "IP_ADDRESS"
        case .licensePlate: "LICENSE_PLATE"
        case .macAddress: "MAC_ADDRESS"
        case .name: "NAME"
        case .password: "PASSWORD"
        case .phone: "PHONE"
        case .pin: "PIN"
        case .swiftCode: "SWIFT_CODE"
        case .ukNationalHealthServiceNumber: "UK_NATIONAL_HEALTH_SERVICE_NUMBER"
        case .ukNationalInsuranceNumber: "UK_NATIONAL_INSURANCE_NUMBER"
        case .ukUniqueTaxpayerReferenceNumber: "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER"
        case .url: "URL"
        case .username: "USERNAME"
        case .usBankAccountNumber: "US_BANK_ACCOUNT_NUMBER"
        case .usBankRoutingNumber: "US_BANK_ROUTING_NUMBER"
        case .usIndividualTaxIdentificationNumber: "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER"
        case .usPassportNumber: "US_PASSPORT_NUMBER"
        case .usSocialSecurityNumber: "US_SOCIAL_SECURITY_NUMBER"
        case .vehicleIdentificationNumber: "VEHICLE_IDENTIFICATION_NUMBER"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailPiiEntityFilter.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANONYMIZED": .anonymized
            case "BLOCKED": .blocked
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anonymized: "ANONYMIZED"
        case .blocked: "BLOCKED"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.BedrockRuntime.GuardrailPiiEntityFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case address
        case age
        case awsAccessKey
        case awsSecretKey
        case caHealthNumber
        case caSocialInsuranceNumber
        case creditDebitCardCvv
        case creditDebitCardExpiry
        case creditDebitCardNumber
        case driverId
        case email
        case internationalBankAccountNumber
        case ipAddress
        case licensePlate
        case macAddress
        case name
        case password
        case phone
        case pin
        case swiftCode
        case ukNationalHealthServiceNumber
        case ukNationalInsuranceNumber
        case ukUniqueTaxpayerReferenceNumber
        case url
        case username
        case usBankAccountNumber
        case usBankRoutingNumber
        case usIndividualTaxIdentificationNumber
        case usPassportNumber
        case usSocialSecurityNumber
        case vehicleIdentificationNumber
        case other(String)
    }
}

extension Amazon.BedrockRuntime.GuardrailPiiEntityFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anonymized
        case blocked
        case none
        case other(String)
    }
}

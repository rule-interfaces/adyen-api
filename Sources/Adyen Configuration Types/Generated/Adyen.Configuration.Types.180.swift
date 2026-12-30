import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalBankIdentificationRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.AdditionalBankIdentificationRequirement.TypeValue
        @Named("additionalBankIdentificationType")
        public var additionalBankIdentificationType: Adyen.Configuration.AdditionalBankIdentificationRequirement.AdditionalBankIdentificationType?
        public var description: String?

        public init(additionalBankIdentificationType: Adyen.Configuration.AdditionalBankIdentificationRequirement.AdditionalBankIdentificationType? = nil, description: String? = nil) {
            self.additionalBankIdentificationType = additionalBankIdentificationType
            self.description = description
            self.type = .additionalBankIdentificationRequirement
        }

        private init(
            type: Adyen.Configuration.AdditionalBankIdentificationRequirement.TypeValue,
            additionalBankIdentificationType: Adyen.Configuration.AdditionalBankIdentificationRequirement.AdditionalBankIdentificationType?,
            description: String?
        ) {
            self.type = type
            self.additionalBankIdentificationType = additionalBankIdentificationType
            self.description = description
        }
    }
}

extension Adyen.Configuration.AdditionalBankIdentificationRequirement.AdditionalBankIdentificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auBsbCode": .auBsbCode
            case "caRoutingNumber": .caRoutingNumber
            case "gbSortCode": .gbSortCode
            case "usRoutingNumber": .usRoutingNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auBsbCode: "auBsbCode"
        case .caRoutingNumber: "caRoutingNumber"
        case .gbSortCode: "gbSortCode"
        case .usRoutingNumber: "usRoutingNumber"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.AdditionalBankIdentificationRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.AdditionalBankIdentificationRequirement {
    public enum AdditionalBankIdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auBsbCode
        case caRoutingNumber
        case gbSortCode
        case usRoutingNumber
        case other(String)
    }
}

extension Adyen.Configuration.AdditionalBankIdentificationRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case additionalBankIdentificationRequirement
    }
}

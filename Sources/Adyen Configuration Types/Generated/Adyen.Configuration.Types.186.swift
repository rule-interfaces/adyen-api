import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrumentRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.PaymentInstrumentRequirement.TypeValue
        public var description: String?
        @Named("issuingCountryCode")
        public var issuingCountryCode: String?
        @Named("issuingCountryCodes")
        public var issuingCountryCodes: [String]?
        @Named("onlyForCrossBalancePlatform")
        public var onlyForCrossBalancePlatform: Bool?
        @Named("paymentInstrumentType")
        public var paymentInstrumentType: Adyen.Configuration.PaymentInstrumentRequirement.PaymentInstrumentType?

        public init(
            description: String? = nil,
            issuingCountryCode: String? = nil,
            issuingCountryCodes: [String]? = nil,
            onlyForCrossBalancePlatform: Bool? = nil,
            paymentInstrumentType: Adyen.Configuration.PaymentInstrumentRequirement.PaymentInstrumentType? = nil
        ) {
            self.description = description
            self.issuingCountryCode = issuingCountryCode
            self.issuingCountryCodes = issuingCountryCodes
            self.onlyForCrossBalancePlatform = onlyForCrossBalancePlatform
            self.paymentInstrumentType = paymentInstrumentType
            self.type = .paymentInstrumentRequirement
        }

        private init(
            type: Adyen.Configuration.PaymentInstrumentRequirement.TypeValue,
            description: String?,
            issuingCountryCode: String?,
            issuingCountryCodes: [String]?,
            onlyForCrossBalancePlatform: Bool?,
            paymentInstrumentType: Adyen.Configuration.PaymentInstrumentRequirement.PaymentInstrumentType?
        ) {
            self.type = type
            self.description = description
            self.issuingCountryCode = issuingCountryCode
            self.issuingCountryCodes = issuingCountryCodes
            self.onlyForCrossBalancePlatform = onlyForCrossBalancePlatform
            self.paymentInstrumentType = paymentInstrumentType
        }
    }
}

extension Adyen.Configuration.PaymentInstrumentRequirement.PaymentInstrumentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BankAccount": .bankAccount
            case "Card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "BankAccount"
        case .card: "Card"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.PaymentInstrumentRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.PaymentInstrumentRequirement {
    public enum PaymentInstrumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

extension Adyen.Configuration.PaymentInstrumentRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentInstrumentRequirement
    }
}

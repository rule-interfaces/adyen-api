public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRoute: Hashable, Sendable, JSON.Coded {
        public var category: Adyen.Configuration.TransferRoute.Category?
        public var country: String?
        public var currency: String?
        public var priority: Adyen.Configuration.TransferRoute.Priority?
        public var requirements: [Adyen.Configuration.TransferRoute.Requirements]?

        public init(
            category: Adyen.Configuration.TransferRoute.Category? = nil,
            country: String? = nil,
            currency: String? = nil,
            priority: Adyen.Configuration.TransferRoute.Priority? = nil,
            requirements: [Adyen.Configuration.TransferRoute.Requirements]? = nil
        ) {
            self.category = category
            self.country = country
            self.currency = currency
            self.priority = priority
            self.requirements = requirements
        }
    }
}

extension Adyen.Configuration.TransferRoute.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank": .bank
            case "card": .card
            case "grants": .grants
            case "interest": .interest
            case "internal": .`internal`
            case "issuedCard": .issuedCard
            case "migration": .migration
            case "platformPayment": .platformPayment
            case "topUp": .topUp
            case "upgrade": .upgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "bank"
        case .card: "card"
        case .grants: "grants"
        case .interest: "interest"
        case .`internal`: "internal"
        case .issuedCard: "issuedCard"
        case .migration: "migration"
        case .platformPayment: "platformPayment"
        case .topUp: "topUp"
        case .upgrade: "upgrade"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransferRoute.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "fast": .fast
            case "instant": .instant
            case "internal": .`internal`
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .fast: "fast"
        case .instant: "instant"
        case .`internal`: "internal"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransferRoute.Requirements {
    public static var coder: Adyen.Configuration.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("additionalBankIdentificationRequirement") {
                    return .additionalBankIdentificationRequirement(try Adyen.Configuration.AdditionalBankIdentificationRequirement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("addressRequirement") { return .addressRequirement(try Adyen.Configuration.AddressRequirement.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("amountMinMaxRequirement") { return .amountMinMaxRequirement(try Adyen.Configuration.AmountMinMaxRequirement.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("amountNonZeroDecimalsRequirement") {
                    return .amountNonZeroDecimalsRequirement(try Adyen.Configuration.AmountNonZeroDecimalsRequirement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("bankAccountIdentificationTypeRequirement") {
                    return .bankAccountIdentificationTypeRequirement(try Adyen.Configuration.BankAccountIdentificationTypeRequirement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ibanAccountIdentificationRequirement") {
                    return .ibanAccountIdentificationRequirement(try Adyen.Configuration.IbanAccountIdentificationRequirement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("paymentInstrumentRequirement") {
                    return .paymentInstrumentRequirement(try Adyen.Configuration.PaymentInstrumentRequirement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("usInstantPayoutAddressRequirement") {
                    return .usInstantPayoutAddressRequirement(try Adyen.Configuration.USInstantPayoutAddressRequirement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("usInternationalAchAddressRequirement") {
                    return .usInternationalAchAddressRequirement(try Adyen.Configuration.USInternationalAchAddressRequirement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("usInternationalAchPriorityRequirement") {
                    return .usInternationalAchPriorityRequirement(try Adyen.Configuration.USInternationalAchPriorityRequirement.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .additionalBankIdentificationRequirement(let value): try Adyen.Configuration.AdditionalBankIdentificationRequirement.coder.json(value)
                case .addressRequirement(let value): try Adyen.Configuration.AddressRequirement.coder.json(value)
                case .amountMinMaxRequirement(let value): try Adyen.Configuration.AmountMinMaxRequirement.coder.json(value)
                case .amountNonZeroDecimalsRequirement(let value): try Adyen.Configuration.AmountNonZeroDecimalsRequirement.coder.json(value)
                case .bankAccountIdentificationTypeRequirement(let value): try Adyen.Configuration.BankAccountIdentificationTypeRequirement.coder.json(value)
                case .ibanAccountIdentificationRequirement(let value): try Adyen.Configuration.IbanAccountIdentificationRequirement.coder.json(value)
                case .paymentInstrumentRequirement(let value): try Adyen.Configuration.PaymentInstrumentRequirement.coder.json(value)
                case .usInstantPayoutAddressRequirement(let value): try Adyen.Configuration.USInstantPayoutAddressRequirement.coder.json(value)
                case .usInternationalAchAddressRequirement(let value): try Adyen.Configuration.USInternationalAchAddressRequirement.coder.json(value)
                case .usInternationalAchPriorityRequirement(let value): try Adyen.Configuration.USInternationalAchPriorityRequirement.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Configuration.TransferRoute {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case card
        case grants
        case interest
        case `internal`
        case issuedCard
        case migration
        case platformPayment
        case topUp
        case upgrade
        case other(String)
    }
}

extension Adyen.Configuration.TransferRoute {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case fast
        case instant
        case `internal`
        case regular
        case wire
        case other(String)
    }
}

extension Adyen.Configuration.TransferRoute {
    public enum Requirements: Hashable, Sendable, JSON.Coded {
        indirect case additionalBankIdentificationRequirement(Adyen.Configuration.AdditionalBankIdentificationRequirement)
        indirect case addressRequirement(Adyen.Configuration.AddressRequirement)
        indirect case amountMinMaxRequirement(Adyen.Configuration.AmountMinMaxRequirement)
        indirect case amountNonZeroDecimalsRequirement(Adyen.Configuration.AmountNonZeroDecimalsRequirement)
        indirect case bankAccountIdentificationTypeRequirement(Adyen.Configuration.BankAccountIdentificationTypeRequirement)
        indirect case ibanAccountIdentificationRequirement(Adyen.Configuration.IbanAccountIdentificationRequirement)
        indirect case paymentInstrumentRequirement(Adyen.Configuration.PaymentInstrumentRequirement)
        indirect case usInstantPayoutAddressRequirement(Adyen.Configuration.USInstantPayoutAddressRequirement)
        indirect case usInternationalAchAddressRequirement(Adyen.Configuration.USInternationalAchAddressRequirement)
        indirect case usInternationalAchPriorityRequirement(Adyen.Configuration.USInternationalAchPriorityRequirement)
        case other(JSON)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePaymentInstrument: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String
        public var id: String
        @Named("issuingCountryCode")
        public var issuingCountryCode: String
        public var type: Adyen.Configuration.UpdatePaymentInstrument.TypeValue
        @Named("additionalBankAccountIdentifications")
        public var additionalBankAccountIdentifications: [Adyen.Configuration.IbanAccountIdentification]?
        @Named("bankAccount")
        public var bankAccount: Adyen.Configuration.BankAccountDetails?
        public var card: Adyen.Configuration.Card?
        public var description: String?
        @Named("paymentInstrumentGroupId")
        public var paymentInstrumentGroupId: String?
        public var reference: String?
        @Named("replacedById")
        public var replacedById: String?
        @Named("replacementOfId")
        public var replacementOfId: String?
        public var status: Adyen.Configuration.UpdatePaymentInstrument.Status?
        @Named("statusComment")
        public var statusComment: String?
        @Named("statusReason")
        public var statusReason: Adyen.Configuration.UpdatePaymentInstrument.StatusReason?

        @inline(never)
        public init(
            balanceAccountId: String,
            id: String,
            issuingCountryCode: String,
            type: Adyen.Configuration.UpdatePaymentInstrument.TypeValue,
            additionalBankAccountIdentifications: [Adyen.Configuration.IbanAccountIdentification]? = nil,
            bankAccount: Adyen.Configuration.BankAccountDetails? = nil,
            card: Adyen.Configuration.Card? = nil,
            description: String? = nil,
            paymentInstrumentGroupId: String? = nil,
            reference: String? = nil,
            replacedById: String? = nil,
            replacementOfId: String? = nil,
            status: Adyen.Configuration.UpdatePaymentInstrument.Status? = nil,
            statusComment: String? = nil,
            statusReason: Adyen.Configuration.UpdatePaymentInstrument.StatusReason? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.id = id
            self.issuingCountryCode = issuingCountryCode
            self.type = type
            self.additionalBankAccountIdentifications = additionalBankAccountIdentifications
            self.bankAccount = bankAccount
            self.card = card
            self.description = description
            self.paymentInstrumentGroupId = paymentInstrumentGroupId
            self.reference = reference
            self.replacedById = replacedById
            self.replacementOfId = replacementOfId
            self.status = status
            self.statusComment = statusComment
            self.statusReason = statusReason
        }
    }
}

extension Adyen.Configuration.UpdatePaymentInstrument.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "closed": .closed
            case "inactive": .inactive
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .closed: "closed"
        case .inactive: "inactive"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.UpdatePaymentInstrument.StatusReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountClosure": .accountClosure
            case "damaged": .damaged
            case "endOfLife": .endOfLife
            case "expired": .expired
            case "lost": .lost
            case "other": .other
            case "stolen": .stolen
            case "suspectedFraud": .suspectedFraud
            case "transactionRule": .transactionRule
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountClosure: "accountClosure"
        case .damaged: "damaged"
        case .endOfLife: "endOfLife"
        case .expired: "expired"
        case .lost: "lost"
        case .other: "other"
        case .stolen: "stolen"
        case .suspectedFraud: "suspectedFraud"
        case .transactionRule: "transactionRule"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Configuration.UpdatePaymentInstrument.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankAccount": .bankAccount
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bankAccount"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.UpdatePaymentInstrument {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}

extension Adyen.Configuration.UpdatePaymentInstrument {
    public enum StatusReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosure
        case damaged
        case endOfLife
        case expired
        case lost
        case other
        case stolen
        case suspectedFraud
        case transactionRule
        case otherValue(String)
    }
}

extension Adyen.Configuration.UpdatePaymentInstrument {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

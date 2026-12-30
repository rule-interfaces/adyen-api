import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrument: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String
        public var id: String
        @Named("issuingCountryCode")
        public var issuingCountryCode: String
        public var type: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.TypeValue
        @Named("additionalBankAccountIdentifications")
        public var additionalBankAccountIdentifications: [Adyen.Webhooks.Relayed.Authorisation.IbanAccountIdentification]?
        @Named("bankAccount")
        public var bankAccount: Adyen.Webhooks.Relayed.Authorisation.BankAccountDetails?
        public var card: Adyen.Webhooks.Relayed.Authorisation.Card?
        public var description: String?
        @Named("paymentInstrumentGroupId")
        public var paymentInstrumentGroupId: String?
        public var reference: String?
        @Named("replacedById")
        public var replacedById: String?
        @Named("replacementOfId")
        public var replacementOfId: String?
        public var status: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.Status?
        @Named("statusComment")
        public var statusComment: String?
        @Named("statusReason")
        public var statusReason: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.StatusReason?

        @inline(never)
        public init(
            balanceAccountId: String,
            id: String,
            issuingCountryCode: String,
            type: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.TypeValue,
            additionalBankAccountIdentifications: [Adyen.Webhooks.Relayed.Authorisation.IbanAccountIdentification]? = nil,
            bankAccount: Adyen.Webhooks.Relayed.Authorisation.BankAccountDetails? = nil,
            card: Adyen.Webhooks.Relayed.Authorisation.Card? = nil,
            description: String? = nil,
            paymentInstrumentGroupId: String? = nil,
            reference: String? = nil,
            replacedById: String? = nil,
            replacementOfId: String? = nil,
            status: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.Status? = nil,
            statusComment: String? = nil,
            statusReason: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.StatusReason? = nil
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

extension Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.Status {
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

extension Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.StatusReason {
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

extension Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument.TypeValue {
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

extension Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument {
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

extension Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

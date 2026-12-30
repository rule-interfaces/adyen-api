import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifiedAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("accountName")
        public var accountName: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("accountType")
        public var accountType: Adyen.Open.Banking.VerifiedAccount.AccountType
        public var currency: String
        public var identifiers: Adyen.Open.Banking.AccountIdentifiers
        public var parties: [Adyen.Open.Banking.AccountParty]
        @Named("bankName")
        public var bankName: String?

        public init(
            accountId: String,
            accountName: String,
            accountNumber: String,
            accountType: Adyen.Open.Banking.VerifiedAccount.AccountType,
            currency: String,
            identifiers: Adyen.Open.Banking.AccountIdentifiers,
            parties: [Adyen.Open.Banking.AccountParty],
            bankName: String? = nil
        ) {
            self.accountId = accountId
            self.accountName = accountName
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.currency = currency
            self.identifiers = identifiers
            self.parties = parties
            self.bankName = bankName
        }
    }
}

extension Adyen.Open.Banking.VerifiedAccount.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CURRENT": .current
            case "SAVINGS": .savings
            case "BUSINESS": .business
            case "CREDIT_CARD": .creditCard
            case "LOAN": .loan
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "CURRENT"
        case .savings: "SAVINGS"
        case .business: "BUSINESS"
        case .creditCard: "CREDIT_CARD"
        case .loan: "LOAN"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Adyen.Open.Banking.VerifiedAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case savings
        case business
        case creditCard
        case loan
        case unknown
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutBankAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountType")
        public var accountType: Adyen.Checkout.CheckoutBankAccount.AccountType?
        @Named("bankAccountNumber")
        public var bankAccountNumber: String?
        @Named("bankCity")
        public var bankCity: String?
        @Named("bankLocationId")
        public var bankLocationId: String?
        @Named("bankName")
        public var bankName: String?
        public var bic: String?
        @Named("countryCode")
        public var countryCode: String?
        public var iban: String?
        @Named("ownerName")
        public var ownerName: String?
        @Named("taxId")
        public var taxId: String?

        public init(
            accountType: Adyen.Checkout.CheckoutBankAccount.AccountType? = nil,
            bankAccountNumber: String? = nil,
            bankCity: String? = nil,
            bankLocationId: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            countryCode: String? = nil,
            iban: String? = nil,
            ownerName: String? = nil,
            taxId: String? = nil
        ) {
            self.accountType = accountType
            self.bankAccountNumber = bankAccountNumber
            self.bankCity = bankCity
            self.bankLocationId = bankLocationId
            self.bankName = bankName
            self.bic = bic
            self.countryCode = countryCode
            self.iban = iban
            self.ownerName = ownerName
            self.taxId = taxId
        }
    }
}

extension Adyen.Checkout.CheckoutBankAccount.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balance": .balance
            case "checking": .checking
            case "deposit": .deposit
            case "general": .general
            case "other": .other
            case "payment": .payment
            case "savings": .savings
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balance: "balance"
        case .checking: "checking"
        case .deposit: "deposit"
        case .general: "general"
        case .other: "other"
        case .payment: "payment"
        case .savings: "savings"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Checkout.CheckoutBankAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balance
        case checking
        case deposit
        case general
        case other
        case payment
        case savings
        case otherValue(String)
    }
}

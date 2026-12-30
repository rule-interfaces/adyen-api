import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchDetails: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderType")
        public var accountHolderType: Adyen.Checkout.AchDetails.AccountHolderType?
        @Named("bankAccountNumber")
        public var bankAccountNumber: String?
        @Named("bankAccountType")
        public var bankAccountType: Adyen.Checkout.AchDetails.BankAccountType?
        @Named("bankLocationId")
        public var bankLocationId: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("encryptedBankAccountNumber")
        public var encryptedBankAccountNumber: String?
        @Named("encryptedBankLocationId")
        public var encryptedBankLocationId: String?
        @Named("ownerName")
        public var ownerName: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?
        public var type: Adyen.Checkout.AchDetails.TypeValue?

        public init(
            accountHolderType: Adyen.Checkout.AchDetails.AccountHolderType? = nil,
            bankAccountNumber: String? = nil,
            bankAccountType: Adyen.Checkout.AchDetails.BankAccountType? = nil,
            bankLocationId: String? = nil,
            checkoutAttemptId: String? = nil,
            encryptedBankAccountNumber: String? = nil,
            encryptedBankLocationId: String? = nil,
            ownerName: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            transferInstrumentId: String? = nil,
            type: Adyen.Checkout.AchDetails.TypeValue? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.bankAccountNumber = bankAccountNumber
            self.bankAccountType = bankAccountType
            self.bankLocationId = bankLocationId
            self.checkoutAttemptId = checkoutAttemptId
            self.encryptedBankAccountNumber = encryptedBankAccountNumber
            self.encryptedBankLocationId = encryptedBankLocationId
            self.ownerName = ownerName
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.transferInstrumentId = transferInstrumentId
            self.type = type
        }
    }
}

extension Adyen.Checkout.AchDetails.AccountHolderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "personal": .personal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .personal: "personal"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AchDetails.BankAccountType {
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

extension Adyen.Checkout.AchDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "ach_plaid": .achPlaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .achPlaid: "ach_plaid"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AchDetails {
    public enum AccountHolderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}

extension Adyen.Checkout.AchDetails {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Adyen.Checkout.AchDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case achPlaid
        case other(String)
    }
}

extension Adyen.Checkout.AchDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountHolderType": accountHolderType as Any,
                "bankAccountNumber": bankAccountNumber as Any,
                "bankAccountType": bankAccountType as Any,
                "bankLocationId": bankLocationId as Any,
                "checkoutAttemptId": checkoutAttemptId as Any,
                "encryptedBankAccountNumber": encryptedBankAccountNumber.map { _ in "hidden" } as Any,
                "encryptedBankLocationId": encryptedBankLocationId.map { _ in "hidden" } as Any,
                "ownerName": ownerName as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "sdkData": sdkData as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "transferInstrumentId": transferInstrumentId as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}

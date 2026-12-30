public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountInfo: Hashable, Sendable, JSON.Coded {
        @Named("accountAgeIndicator")
        public var accountAgeIndicator: Adyen.Checkout.AccountInfo.AccountAgeIndicator?
        @Named("accountChangeDate")
        public var accountChangeDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("accountChangeIndicator")
        public var accountChangeIndicator: Adyen.Checkout.AccountInfo.AccountChangeIndicator?
        @Named("accountCreationDate")
        public var accountCreationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("accountType")
        public var accountType: Adyen.Checkout.AccountInfo.AccountType?
        @Named("addCardAttemptsDay")
        public var addCardAttemptsDay: Int32?
        @Named("deliveryAddressUsageDate")
        public var deliveryAddressUsageDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryAddressUsageIndicator")
        public var deliveryAddressUsageIndicator: Adyen.Checkout.AccountInfo.DeliveryAddressUsageIndicator?
        @Named("homePhone")
        public var homePhone: String?
        @Named("mobilePhone")
        public var mobilePhone: String?
        @Named("passwordChangeDate")
        public var passwordChangeDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("passwordChangeIndicator")
        public var passwordChangeIndicator: Adyen.Checkout.AccountInfo.PasswordChangeIndicator?
        @Named("pastTransactionsDay")
        public var pastTransactionsDay: Int32?
        @Named("pastTransactionsYear")
        public var pastTransactionsYear: Int32?
        @Named("paymentAccountAge")
        public var paymentAccountAge: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("paymentAccountIndicator")
        public var paymentAccountIndicator: Adyen.Checkout.AccountInfo.PaymentAccountIndicator?
        @Named("purchasesLast6Months")
        public var purchasesLast6Months: Int32?
        @Named("suspiciousActivity")
        public var suspiciousActivity: Bool?
        @Named("workPhone")
        public var workPhone: String?

        public init(
            accountAgeIndicator: Adyen.Checkout.AccountInfo.AccountAgeIndicator? = nil,
            accountChangeDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accountChangeIndicator: Adyen.Checkout.AccountInfo.AccountChangeIndicator? = nil,
            accountCreationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accountType: Adyen.Checkout.AccountInfo.AccountType? = nil,
            addCardAttemptsDay: Int32? = nil,
            deliveryAddressUsageDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryAddressUsageIndicator: Adyen.Checkout.AccountInfo.DeliveryAddressUsageIndicator? = nil,
            homePhone: String? = nil,
            mobilePhone: String? = nil,
            passwordChangeDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            passwordChangeIndicator: Adyen.Checkout.AccountInfo.PasswordChangeIndicator? = nil,
            pastTransactionsDay: Int32? = nil,
            pastTransactionsYear: Int32? = nil,
            paymentAccountAge: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paymentAccountIndicator: Adyen.Checkout.AccountInfo.PaymentAccountIndicator? = nil,
            purchasesLast6Months: Int32? = nil,
            suspiciousActivity: Bool? = nil,
            workPhone: String? = nil
        ) {
            self.accountAgeIndicator = accountAgeIndicator
            self.accountChangeDate = accountChangeDate
            self.accountChangeIndicator = accountChangeIndicator
            self.accountCreationDate = accountCreationDate
            self.accountType = accountType
            self.addCardAttemptsDay = addCardAttemptsDay
            self.deliveryAddressUsageDate = deliveryAddressUsageDate
            self.deliveryAddressUsageIndicator = deliveryAddressUsageIndicator
            self.homePhone = homePhone
            self.mobilePhone = mobilePhone
            self.passwordChangeDate = passwordChangeDate
            self.passwordChangeIndicator = passwordChangeIndicator
            self.pastTransactionsDay = pastTransactionsDay
            self.pastTransactionsYear = pastTransactionsYear
            self.paymentAccountAge = paymentAccountAge
            self.paymentAccountIndicator = paymentAccountIndicator
            self.purchasesLast6Months = purchasesLast6Months
            self.suspiciousActivity = suspiciousActivity
            self.workPhone = workPhone
        }
    }
}

extension Adyen.Checkout.AccountInfo.AccountAgeIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notApplicable": .notApplicable
            case "thisTransaction": .thisTransaction
            case "lessThan30Days": .lessThan30Days
            case "from30To60Days": .from30To60Days
            case "moreThan60Days": .moreThan60Days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notApplicable: "notApplicable"
        case .thisTransaction: "thisTransaction"
        case .lessThan30Days: "lessThan30Days"
        case .from30To60Days: "from30To60Days"
        case .moreThan60Days: "moreThan60Days"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AccountInfo.AccountChangeIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "thisTransaction": .thisTransaction
            case "lessThan30Days": .lessThan30Days
            case "from30To60Days": .from30To60Days
            case "moreThan60Days": .moreThan60Days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thisTransaction: "thisTransaction"
        case .lessThan30Days: "lessThan30Days"
        case .from30To60Days: "from30To60Days"
        case .moreThan60Days: "moreThan60Days"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AccountInfo.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notApplicable": .notApplicable
            case "credit": .credit
            case "debit": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notApplicable: "notApplicable"
        case .credit: "credit"
        case .debit: "debit"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AccountInfo.DeliveryAddressUsageIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "thisTransaction": .thisTransaction
            case "lessThan30Days": .lessThan30Days
            case "from30To60Days": .from30To60Days
            case "moreThan60Days": .moreThan60Days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thisTransaction: "thisTransaction"
        case .lessThan30Days: "lessThan30Days"
        case .from30To60Days: "from30To60Days"
        case .moreThan60Days: "moreThan60Days"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AccountInfo.PasswordChangeIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notApplicable": .notApplicable
            case "thisTransaction": .thisTransaction
            case "lessThan30Days": .lessThan30Days
            case "from30To60Days": .from30To60Days
            case "moreThan60Days": .moreThan60Days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notApplicable: "notApplicable"
        case .thisTransaction: "thisTransaction"
        case .lessThan30Days: "lessThan30Days"
        case .from30To60Days: "from30To60Days"
        case .moreThan60Days: "moreThan60Days"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AccountInfo.PaymentAccountIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notApplicable": .notApplicable
            case "thisTransaction": .thisTransaction
            case "lessThan30Days": .lessThan30Days
            case "from30To60Days": .from30To60Days
            case "moreThan60Days": .moreThan60Days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notApplicable: "notApplicable"
        case .thisTransaction: "thisTransaction"
        case .lessThan30Days: "lessThan30Days"
        case .from30To60Days: "from30To60Days"
        case .moreThan60Days: "moreThan60Days"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AccountInfo {
    public enum AccountAgeIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notApplicable
        case thisTransaction
        case lessThan30Days
        case from30To60Days
        case moreThan60Days
        case other(String)
    }
}

extension Adyen.Checkout.AccountInfo {
    public enum AccountChangeIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thisTransaction
        case lessThan30Days
        case from30To60Days
        case moreThan60Days
        case other(String)
    }
}

extension Adyen.Checkout.AccountInfo {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notApplicable
        case credit
        case debit
        case other(String)
    }
}

extension Adyen.Checkout.AccountInfo {
    public enum DeliveryAddressUsageIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thisTransaction
        case lessThan30Days
        case from30To60Days
        case moreThan60Days
        case other(String)
    }
}

extension Adyen.Checkout.AccountInfo {
    public enum PasswordChangeIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notApplicable
        case thisTransaction
        case lessThan30Days
        case from30To60Days
        case moreThan60Days
        case other(String)
    }
}

extension Adyen.Checkout.AccountInfo {
    public enum PaymentAccountIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notApplicable
        case thisTransaction
        case lessThan30Days
        case from30To60Days
        case moreThan60Days
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenMandate: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var currency: String
        @Named("endsAt")
        public var endsAt: String
        public var frequency: Adyen.Checkout.TokenMandate.Frequency
        @Named("mandateId")
        public var mandateId: String
        @Named("providerId")
        public var providerId: String
        public var status: String
        @Named("txVariant")
        public var txVariant: String
        @Named("accountIdType")
        public var accountIdType: String?
        @Named("amountRule")
        public var amountRule: Adyen.Checkout.TokenMandate.AmountRule?
        @Named("billingAttemptsRule")
        public var billingAttemptsRule: Adyen.Checkout.TokenMandate.BillingAttemptsRule?
        @Named("billingDay")
        public var billingDay: String?
        public var count: String?
        @Named("maskedAccountId")
        public var maskedAccountId: String?
        @Named("minAmount")
        public var minAmount: String?
        @Named("previousMandateId")
        public var previousMandateId: String?
        @Named("purposeCode")
        public var purposeCode: String?
        @Named("recurringAmount")
        public var recurringAmount: String?
        @Named("recurringStatement")
        public var recurringStatement: String?
        public var remarks: String?
        @Named("retryPolicy")
        public var retryPolicy: Adyen.Checkout.TokenMandate.RetryPolicy?
        @Named("startsAt")
        public var startsAt: String?

        public init(
            amount: String,
            currency: String,
            endsAt: String,
            frequency: Adyen.Checkout.TokenMandate.Frequency,
            mandateId: String,
            providerId: String,
            status: String,
            txVariant: String,
            accountIdType: String? = nil,
            amountRule: Adyen.Checkout.TokenMandate.AmountRule? = nil,
            billingAttemptsRule: Adyen.Checkout.TokenMandate.BillingAttemptsRule? = nil,
            billingDay: String? = nil,
            count: String? = nil,
            maskedAccountId: String? = nil,
            minAmount: String? = nil,
            previousMandateId: String? = nil,
            purposeCode: String? = nil,
            recurringAmount: String? = nil,
            recurringStatement: String? = nil,
            remarks: String? = nil,
            retryPolicy: Adyen.Checkout.TokenMandate.RetryPolicy? = nil,
            startsAt: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.endsAt = endsAt
            self.frequency = frequency
            self.mandateId = mandateId
            self.providerId = providerId
            self.status = status
            self.txVariant = txVariant
            self.accountIdType = accountIdType
            self.amountRule = amountRule
            self.billingAttemptsRule = billingAttemptsRule
            self.billingDay = billingDay
            self.count = count
            self.maskedAccountId = maskedAccountId
            self.minAmount = minAmount
            self.previousMandateId = previousMandateId
            self.purposeCode = purposeCode
            self.recurringAmount = recurringAmount
            self.recurringStatement = recurringStatement
            self.remarks = remarks
            self.retryPolicy = retryPolicy
            self.startsAt = startsAt
        }
    }
}

extension Adyen.Checkout.TokenMandate.AmountRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max": .max
            case "exact": .exact
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "max"
        case .exact: "exact"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.TokenMandate.BillingAttemptsRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "before": .before
            case "after": .after
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .before: "before"
        case .after: "after"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.TokenMandate.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adhoc": .adhoc
            case "daily": .daily
            case "weekly": .weekly
            case "biWeekly": .biWeekly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "halfYearly": .halfYearly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adhoc: "adhoc"
        case .daily: "daily"
        case .weekly: "weekly"
        case .biWeekly: "biWeekly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .halfYearly: "halfYearly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.TokenMandate.RetryPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.TokenMandate {
    public enum AmountRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case exact
        case other(String)
    }
}

extension Adyen.Checkout.TokenMandate {
    public enum BillingAttemptsRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case before
        case after
        case other(String)
    }
}

extension Adyen.Checkout.TokenMandate {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case daily
        case weekly
        case biWeekly
        case monthly
        case quarterly
        case halfYearly
        case yearly
        case other(String)
    }
}

extension Adyen.Checkout.TokenMandate {
    public enum RetryPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

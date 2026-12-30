import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mandate: Hashable, Sendable, JSON.Coded {
        public var amount: String
        @Named("endsAt")
        public var endsAt: String
        public var frequency: Adyen.Checkout.Mandate.Frequency
        @Named("amountRule")
        public var amountRule: Adyen.Checkout.Mandate.AmountRule?
        @Named("billingAttemptsRule")
        public var billingAttemptsRule: Adyen.Checkout.Mandate.BillingAttemptsRule?
        @Named("billingDay")
        public var billingDay: String?
        public var count: String?
        public var remarks: String?
        @Named("startsAt")
        public var startsAt: String?

        public init(
            amount: String,
            endsAt: String,
            frequency: Adyen.Checkout.Mandate.Frequency,
            amountRule: Adyen.Checkout.Mandate.AmountRule? = nil,
            billingAttemptsRule: Adyen.Checkout.Mandate.BillingAttemptsRule? = nil,
            billingDay: String? = nil,
            count: String? = nil,
            remarks: String? = nil,
            startsAt: String? = nil
        ) {
            self.amount = amount
            self.endsAt = endsAt
            self.frequency = frequency
            self.amountRule = amountRule
            self.billingAttemptsRule = billingAttemptsRule
            self.billingDay = billingDay
            self.count = count
            self.remarks = remarks
            self.startsAt = startsAt
        }
    }
}

extension Adyen.Checkout.Mandate.AmountRule {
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

extension Adyen.Checkout.Mandate.BillingAttemptsRule {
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

extension Adyen.Checkout.Mandate.Frequency {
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

extension Adyen.Checkout.Mandate {
    public enum AmountRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case exact
        case other(String)
    }
}

extension Adyen.Checkout.Mandate {
    public enum BillingAttemptsRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case before
        case after
        case other(String)
    }
}

extension Adyen.Checkout.Mandate {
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

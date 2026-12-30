import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixRecurring: Hashable, Sendable, JSON.Coded {
        @Named("billingDate")
        public var billingDate: String?
        @Named("businessDayOnly")
        public var businessDayOnly: Bool?
        @Named("endsAt")
        public var endsAt: String?
        public var frequency: Adyen.Checkout.PixRecurring.Frequency?
        @Named("minAmount")
        public var minAmount: Adyen.Checkout.Amount?
        @Named("originalPspReference")
        public var originalPspReference: String?
        @Named("recurringAmount")
        public var recurringAmount: Adyen.Checkout.Amount?
        @Named("recurringStatement")
        public var recurringStatement: String?
        @Named("retryPolicy")
        public var retryPolicy: Bool?
        @Named("startsAt")
        public var startsAt: String?

        public init(
            billingDate: String? = nil,
            businessDayOnly: Bool? = nil,
            endsAt: String? = nil,
            frequency: Adyen.Checkout.PixRecurring.Frequency? = nil,
            minAmount: Adyen.Checkout.Amount? = nil,
            originalPspReference: String? = nil,
            recurringAmount: Adyen.Checkout.Amount? = nil,
            recurringStatement: String? = nil,
            retryPolicy: Bool? = nil,
            startsAt: String? = nil
        ) {
            self.billingDate = billingDate
            self.businessDayOnly = businessDayOnly
            self.endsAt = endsAt
            self.frequency = frequency
            self.minAmount = minAmount
            self.originalPspReference = originalPspReference
            self.recurringAmount = recurringAmount
            self.recurringStatement = recurringStatement
            self.retryPolicy = retryPolicy
            self.startsAt = startsAt
        }
    }
}

extension Adyen.Checkout.PixRecurring.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekly": .weekly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "half-yearly": .halfYearly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .halfYearly: "half-yearly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PixRecurring {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case halfYearly
        case yearly
        case other(String)
    }
}

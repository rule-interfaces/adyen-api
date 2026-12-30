import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringTopUp: Hashable, Sendable, JSON.Coded {
        public var counterparty: Adyen.Configuration.TopUpCounterparty
        public var description: String
        public var id: String
        @Named("topUpAmount")
        public var topUpAmount: Adyen.Configuration.TopUpAmount
        public var trigger: Adyen.Configuration.Trigger
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var status: Adyen.Configuration.RecurringTopUp.Status?

        public init(
            counterparty: Adyen.Configuration.TopUpCounterparty,
            description: String,
            id: String,
            topUpAmount: Adyen.Configuration.TopUpAmount,
            trigger: Adyen.Configuration.Trigger,
            referenceForBeneficiary: String? = nil,
            status: Adyen.Configuration.RecurringTopUp.Status? = nil
        ) {
            self.counterparty = counterparty
            self.description = description
            self.id = id
            self.topUpAmount = topUpAmount
            self.trigger = trigger
            self.referenceForBeneficiary = referenceForBeneficiary
            self.status = status
        }
    }
}

extension Adyen.Configuration.RecurringTopUp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.RecurringTopUp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

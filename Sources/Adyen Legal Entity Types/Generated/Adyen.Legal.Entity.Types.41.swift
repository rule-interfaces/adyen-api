import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitySettings: Hashable, Sendable, JSON.Coded {
        @Named("amountPerIndustry")
        public var amountPerIndustry: [String: Adyen.Legal.Entity.Amount]?
        @Named("authorizedCardUsers")
        public var authorizedCardUsers: Bool?
        @Named("fundingSource")
        public var fundingSource: [Adyen.Legal.Entity.CapabilitySettings.FundingSource]?
        public var interval: Adyen.Legal.Entity.CapabilitySettings.Interval?
        @Named("maxAmount")
        public var maxAmount: Adyen.Legal.Entity.Amount?

        public init(
            amountPerIndustry: [String: Adyen.Legal.Entity.Amount]? = nil,
            authorizedCardUsers: Bool? = nil,
            fundingSource: [Adyen.Legal.Entity.CapabilitySettings.FundingSource]? = nil,
            interval: Adyen.Legal.Entity.CapabilitySettings.Interval? = nil,
            maxAmount: Adyen.Legal.Entity.Amount? = nil
        ) {
            self.amountPerIndustry = amountPerIndustry
            self.authorizedCardUsers = authorizedCardUsers
            self.fundingSource = fundingSource
            self.interval = interval
            self.maxAmount = maxAmount
        }
    }
}

extension Adyen.Legal.Entity.CapabilitySettings.FundingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.CapabilitySettings.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "monthly": .monthly
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .monthly: "monthly"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.CapabilitySettings {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Legal.Entity.CapabilitySettings {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case weekly
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitySettings: Hashable, Sendable, JSON.Coded {
        @Named("amountPerIndustry")
        public var amountPerIndustry: [String: Adyen.Configuration.Amount]?
        @Named("authorizedCardUsers")
        public var authorizedCardUsers: Bool?
        @Named("fundingSource")
        public var fundingSource: [Adyen.Configuration.CapabilitySettings.FundingSource]?
        public var interval: Adyen.Configuration.CapabilitySettings.Interval?
        @Named("maxAmount")
        public var maxAmount: Adyen.Configuration.Amount?

        public init(
            amountPerIndustry: [String: Adyen.Configuration.Amount]? = nil,
            authorizedCardUsers: Bool? = nil,
            fundingSource: [Adyen.Configuration.CapabilitySettings.FundingSource]? = nil,
            interval: Adyen.Configuration.CapabilitySettings.Interval? = nil,
            maxAmount: Adyen.Configuration.Amount? = nil
        ) {
            self.amountPerIndustry = amountPerIndustry
            self.authorizedCardUsers = authorizedCardUsers
            self.fundingSource = fundingSource
            self.interval = interval
            self.maxAmount = maxAmount
        }
    }
}

extension Adyen.Configuration.CapabilitySettings.FundingSource {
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

extension Adyen.Configuration.CapabilitySettings.Interval {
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

extension Adyen.Configuration.CapabilitySettings {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Configuration.CapabilitySettings {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case weekly
        case other(String)
    }
}

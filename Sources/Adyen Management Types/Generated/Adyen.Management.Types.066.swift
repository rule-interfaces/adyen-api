import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnlineDonationSettings: Hashable, Sendable, JSON.Coded {
        @Named("defaultAmount")
        public var defaultAmount: Adyen.Management.DonationAmount?
        @Named("donationType")
        public var donationType: Adyen.Management.OnlineDonationSettings.DonationType?
        @Named("merchantAccounts")
        public var merchantAccounts: [String]?
        @Named("storeIds")
        public var storeIds: [String]?

        public init(
            defaultAmount: Adyen.Management.DonationAmount? = nil,
            donationType: Adyen.Management.OnlineDonationSettings.DonationType? = nil,
            merchantAccounts: [String]? = nil,
            storeIds: [String]? = nil
        ) {
            self.defaultAmount = defaultAmount
            self.donationType = donationType
            self.merchantAccounts = merchantAccounts
            self.storeIds = storeIds
        }
    }
}

extension Adyen.Management.OnlineDonationSettings.DonationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "roundup": .roundup
            case "fixedAmounts": .fixedAmounts
            case "fixedAmountsRoundup": .fixedAmountsRoundup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .roundup: "roundup"
        case .fixedAmounts: "fixedAmounts"
        case .fixedAmountsRoundup: "fixedAmountsRoundup"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.OnlineDonationSettings {
    public enum DonationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundup
        case fixedAmounts
        case fixedAmountsRoundup
        case other(String)
    }
}

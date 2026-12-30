import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnlineDonationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var amounts: [Adyen.Management.DonationAmount]?
        @Named("defaultCurrency")
        public var defaultCurrency: String?
        @Named("donationType")
        public var donationType: Adyen.Management.OnlineDonationSettingsResponse.DonationType?
        @Named("merchantAccounts")
        public var merchantAccounts: [String]?
        @Named("storeIds")
        public var storeIds: [String]?

        public init(
            amounts: [Adyen.Management.DonationAmount]? = nil,
            defaultCurrency: String? = nil,
            donationType: Adyen.Management.OnlineDonationSettingsResponse.DonationType? = nil,
            merchantAccounts: [String]? = nil,
            storeIds: [String]? = nil
        ) {
            self.amounts = amounts
            self.defaultCurrency = defaultCurrency
            self.donationType = donationType
            self.merchantAccounts = merchantAccounts
            self.storeIds = storeIds
        }
    }
}

extension Adyen.Management.OnlineDonationSettingsResponse.DonationType {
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

extension Adyen.Management.OnlineDonationSettingsResponse {
    public enum DonationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundup
        case fixedAmounts
        case fixedAmountsRoundup
        case other(String)
    }
}

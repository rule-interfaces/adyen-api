import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InPersonDonationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var amounts: [Adyen.Management.DonationAmount]?
        @Named("defaultCurrency")
        public var defaultCurrency: String?
        @Named("displayTextField")
        public var displayTextField: Adyen.Management.InPersonDonationSettingsResponse.DisplayTextField?
        @Named("donationFlow")
        public var donationFlow: Adyen.Management.InPersonDonationSettingsResponse.DonationFlow?
        @Named("donationType")
        public var donationType: Adyen.Management.InPersonDonationSettingsResponse.DonationType?
        @Named("merchantAccounts")
        public var merchantAccounts: [String]?
        @Named("presentCardTimeoutMs")
        public var presentCardTimeoutMs: Int64?
        @Named("promptTimeoutMs")
        public var promptTimeoutMs: Int64?
        @Named("storeIds")
        public var storeIds: [String]?

        public init(
            amounts: [Adyen.Management.DonationAmount]? = nil,
            defaultCurrency: String? = nil,
            displayTextField: Adyen.Management.InPersonDonationSettingsResponse.DisplayTextField? = nil,
            donationFlow: Adyen.Management.InPersonDonationSettingsResponse.DonationFlow? = nil,
            donationType: Adyen.Management.InPersonDonationSettingsResponse.DonationType? = nil,
            merchantAccounts: [String]? = nil,
            presentCardTimeoutMs: Int64? = nil,
            promptTimeoutMs: Int64? = nil,
            storeIds: [String]? = nil
        ) {
            self.amounts = amounts
            self.defaultCurrency = defaultCurrency
            self.displayTextField = displayTextField
            self.donationFlow = donationFlow
            self.donationType = donationType
            self.merchantAccounts = merchantAccounts
            self.presentCardTimeoutMs = presentCardTimeoutMs
            self.promptTimeoutMs = promptTimeoutMs
            self.storeIds = storeIds
        }
    }
}

extension Adyen.Management.InPersonDonationSettingsResponse.DisplayTextField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "causeName": .causeName
            case "nonprofitName": .nonprofitName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .causeName: "causeName"
        case .nonprofitName: "nonprofitName"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.InPersonDonationSettingsResponse.DonationFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oneStep": .oneStep
            case "twoStep": .twoStep
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneStep: "oneStep"
        case .twoStep: "twoStep"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.InPersonDonationSettingsResponse.DonationType {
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

extension Adyen.Management.InPersonDonationSettingsResponse {
    public enum DisplayTextField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case causeName
        case nonprofitName
        case other(String)
    }
}

extension Adyen.Management.InPersonDonationSettingsResponse {
    public enum DonationFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneStep
        case twoStep
        case other(String)
    }
}

extension Adyen.Management.InPersonDonationSettingsResponse {
    public enum DonationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundup
        case fixedAmounts
        case fixedAmountsRoundup
        case other(String)
    }
}

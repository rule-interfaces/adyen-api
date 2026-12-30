import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InPersonDonationSettingsUpdate: Hashable, Sendable, JSON.Coded {
        @Named("defaultAmount")
        public var defaultAmount: Adyen.Management.DonationAmountUpdate?
        @Named("displayTextField")
        public var displayTextField: Adyen.Management.InPersonDonationSettingsUpdate.DisplayTextField?
        @Named("donationFlow")
        public var donationFlow: Adyen.Management.InPersonDonationSettingsUpdate.DonationFlow?
        @Named("donationType")
        public var donationType: Adyen.Management.InPersonDonationSettingsUpdate.DonationType?
        @Named("merchantAccounts")
        public var merchantAccounts: [String]?
        @Named("presentCardTimeoutMs")
        public var presentCardTimeoutMs: Int64?
        @Named("promptTimeoutMs")
        public var promptTimeoutMs: Int64?
        @Named("storeIds")
        public var storeIds: [String]?

        public init(
            defaultAmount: Adyen.Management.DonationAmountUpdate? = nil,
            displayTextField: Adyen.Management.InPersonDonationSettingsUpdate.DisplayTextField? = nil,
            donationFlow: Adyen.Management.InPersonDonationSettingsUpdate.DonationFlow? = nil,
            donationType: Adyen.Management.InPersonDonationSettingsUpdate.DonationType? = nil,
            merchantAccounts: [String]? = nil,
            presentCardTimeoutMs: Int64? = nil,
            promptTimeoutMs: Int64? = nil,
            storeIds: [String]? = nil
        ) {
            self.defaultAmount = defaultAmount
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

extension Adyen.Management.InPersonDonationSettingsUpdate.DisplayTextField {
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

extension Adyen.Management.InPersonDonationSettingsUpdate.DonationFlow {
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

extension Adyen.Management.InPersonDonationSettingsUpdate.DonationType {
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

extension Adyen.Management.InPersonDonationSettingsUpdate {
    public enum DisplayTextField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case causeName
        case nonprofitName
        case other(String)
    }
}

extension Adyen.Management.InPersonDonationSettingsUpdate {
    public enum DonationFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneStep
        case twoStep
        case other(String)
    }
}

extension Adyen.Management.InPersonDonationSettingsUpdate {
    public enum DonationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundup
        case fixedAmounts
        case fixedAmountsRoundup
        case other(String)
    }
}

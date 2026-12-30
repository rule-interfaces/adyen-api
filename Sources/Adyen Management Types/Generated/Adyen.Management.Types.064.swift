public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DonationCampaign: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("nonprofitCause")
        public var nonprofitCause: Adyen.Management.DonationCampaignNonprofitCause
        public var status: Adyen.Management.DonationCampaign.Status
        @Named("accountHolderIds")
        public var accountHolderIds: [String]?
        @Named("activatedAt")
        public var activatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endedAt")
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("inPerson")
        public var inPerson: Adyen.Management.InPersonDonationSettingsResponse?
        public var online: Adyen.Management.OnlineDonationSettingsResponse?

        public init(
            id: String,
            name: String,
            nonprofitCause: Adyen.Management.DonationCampaignNonprofitCause,
            status: Adyen.Management.DonationCampaign.Status,
            accountHolderIds: [String]? = nil,
            activatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inPerson: Adyen.Management.InPersonDonationSettingsResponse? = nil,
            online: Adyen.Management.OnlineDonationSettingsResponse? = nil
        ) {
            self.id = id
            self.name = name
            self.nonprofitCause = nonprofitCause
            self.status = status
            self.accountHolderIds = accountHolderIds
            self.activatedAt = activatedAt
            self.endedAt = endedAt
            self.inPerson = inPerson
            self.online = online
        }
    }
}

extension Adyen.Management.DonationCampaign.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "ended": .ended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .ended: "ended"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.DonationCampaign {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case ended
        case other(String)
    }
}

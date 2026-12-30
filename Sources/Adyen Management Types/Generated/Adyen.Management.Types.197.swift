import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DonationCampaignNonprofitCause: Hashable, Sendable, JSON.Coded {
        @Named("bannerUrl")
        public var bannerUrl: String?
        @Named("causeId")
        public var causeId: String?
        public var description: String?
        @Named("globalWebsiteUrl")
        public var globalWebsiteUrl: String?
        public var goals: [String]?
        @Named("logoUrl")
        public var logoUrl: String?
        @Named("nonprofitName")
        public var nonprofitName: String?
        @Named("termsAndConditionsUrl")
        public var termsAndConditionsUrl: String?

        public init(
            bannerUrl: String? = nil,
            causeId: String? = nil,
            description: String? = nil,
            globalWebsiteUrl: String? = nil,
            goals: [String]? = nil,
            logoUrl: String? = nil,
            nonprofitName: String? = nil,
            termsAndConditionsUrl: String? = nil
        ) {
            self.bannerUrl = bannerUrl
            self.causeId = causeId
            self.description = description
            self.globalWebsiteUrl = globalWebsiteUrl
            self.goals = goals
            self.logoUrl = logoUrl
            self.nonprofitName = nonprofitName
            self.termsAndConditionsUrl = termsAndConditionsUrl
        }
    }
}

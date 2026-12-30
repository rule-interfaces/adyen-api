import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DonationCampaign: Hashable, Sendable, JSON.Coded {
        public var amounts: Adyen.Checkout.Amounts?
        @Named("bannerUrl")
        public var bannerUrl: String?
        @Named("campaignName")
        public var campaignName: String?
        @Named("causeName")
        public var causeName: String?
        public var donation: Adyen.Checkout.Donation?
        public var id: String?
        @Named("logoUrl")
        public var logoUrl: String?
        @Named("nonprofitDescription")
        public var nonprofitDescription: String?
        @Named("nonprofitName")
        public var nonprofitName: String?
        @Named("nonprofitUrl")
        public var nonprofitUrl: String?
        @Named("termsAndConditionsUrl")
        public var termsAndConditionsUrl: String?

        public init(
            amounts: Adyen.Checkout.Amounts? = nil,
            bannerUrl: String? = nil,
            campaignName: String? = nil,
            causeName: String? = nil,
            donation: Adyen.Checkout.Donation? = nil,
            id: String? = nil,
            logoUrl: String? = nil,
            nonprofitDescription: String? = nil,
            nonprofitName: String? = nil,
            nonprofitUrl: String? = nil,
            termsAndConditionsUrl: String? = nil
        ) {
            self.amounts = amounts
            self.bannerUrl = bannerUrl
            self.campaignName = campaignName
            self.causeName = causeName
            self.donation = donation
            self.id = id
            self.logoUrl = logoUrl
            self.nonprofitDescription = nonprofitDescription
            self.nonprofitName = nonprofitName
            self.nonprofitUrl = nonprofitUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
        }
    }
}

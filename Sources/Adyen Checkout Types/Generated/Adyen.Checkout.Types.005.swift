import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DonationCampaignsResponse: Hashable, Sendable, JSON.Coded {
        @Named("donationCampaigns")
        public var donationCampaigns: [Adyen.Checkout.DonationCampaign]?

        public init(donationCampaigns: [Adyen.Checkout.DonationCampaign]? = nil) {
            self.donationCampaigns = donationCampaigns
        }
    }
}

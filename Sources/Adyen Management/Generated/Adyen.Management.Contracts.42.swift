public import Adyen_Management_Types

extension Adyen.Management.Path.Company.DonationCampaign {
    public struct Status: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let donationCampaignId: String
    }
}

extension Adyen.Management.Path.Company.DonationCampaign {
    public var status: Adyen.Management.Path.Company.DonationCampaign.Status { .init(contract: contract, companyId: companyId, donationCampaignId: donationCampaignId) }
}

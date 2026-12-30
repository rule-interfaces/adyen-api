import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company.DonationCampaign {
    public struct StatusStep: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let donationCampaignId: String
        package let status: String
    }
}

extension Adyen.Management.Path.Company.DonationCampaign {
    public func status(_ status: String) -> Adyen.Management.Path.Company.DonationCampaign.StatusStep {
        .init(contract: contract, companyId: companyId, donationCampaignId: donationCampaignId, status: status)
    }
}

extension Adyen.Management.Path.Company.DonationCampaign.StatusStep {
    public func update() async throws(Adyen.Management.Failure) -> Adyen.Management.DonationCampaign {
        try await self.contract.companies.campaignManagement.status.update(companyId: self.companyId, donationCampaignId: self.donationCampaignId, status: self.status)
    }
}

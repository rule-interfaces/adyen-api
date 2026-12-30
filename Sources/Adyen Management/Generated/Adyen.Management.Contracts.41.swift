import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct DonationCampaign: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let donationCampaignId: String
    }
}

extension Adyen.Management.Path.Company {
    public func donationCampaign(_ donationCampaignId: String) -> Adyen.Management.Path.Company.DonationCampaign {
        .init(contract: contract, companyId: companyId, donationCampaignId: donationCampaignId)
    }
}

extension Adyen.Management.Path.Company.DonationCampaign {
    public func update(
        accountHolderIds: [String]? = nil,
        inPerson: Adyen.Management.InPersonDonationSettingsUpdate? = nil,
        name: String? = nil,
        online: Adyen.Management.OnlineDonationSettingsUpdate? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.DonationCampaign {
        try await self.contract.companies.campaignManagement.update(
            companyId: self.companyId,
            donationCampaignId: self.donationCampaignId,
            AdyenManagementContracts1.Companies.CampaignManagement.Request.Update(accountHolderIds: accountHolderIds, inPerson: inPerson, name: name, online: online)
        )
    }

    public func delete() async throws(Adyen.Management.Failure) { try await self.contract.companies.campaignManagement.delete(companyId: self.companyId, donationCampaignId: self.donationCampaignId) }
}

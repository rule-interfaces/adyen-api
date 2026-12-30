import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct CampaignManagement: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var campaignManagement: Adyen.Management.Path.Company.CampaignManagement { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.CampaignManagement {
    public func create(
        name: String,
        nonprofitCauseId: String,
        accountHolderIds: [String]? = nil,
        inPerson: Adyen.Management.InPersonDonationSettings? = nil,
        online: Adyen.Management.OnlineDonationSettings? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.DonationCampaign {
        try await self.contract.companies.campaignManagement.create(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.CampaignManagement.Request.Create(
                name: name,
                nonprofitCauseId: nonprofitCauseId,
                accountHolderIds: accountHolderIds,
                inPerson: inPerson,
                online: online
            )
        )
    }
}

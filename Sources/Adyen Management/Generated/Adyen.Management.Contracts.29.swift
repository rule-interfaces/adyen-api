import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company.CampaignManagement {
    public struct AccountHolder: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let accountHolderId: String
    }
}

extension Adyen.Management.Path.Company.CampaignManagement {
    public func accountHolder(_ accountHolderId: String) -> Adyen.Management.Path.Company.CampaignManagement.AccountHolder {
        .init(contract: contract, companyId: companyId, accountHolderId: accountHolderId)
    }
}

extension Adyen.Management.Path.Company.CampaignManagement.AccountHolder {
    public func get(status: String? = nil, pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListDonationCampaignsResponse {
        try await self.contract.companies.campaignManagement.accountHolders.get(
            companyId: self.companyId,
            accountHolderId: self.accountHolderId,
            AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders.Request.GetQuery(status: status, pageNumber: pageNumber, pageSize: pageSize)
        )
    }
}

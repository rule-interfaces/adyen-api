public import Adyen_Management_Types

extension Adyen.Management.Path.Company.CampaignManagement {
    public struct AccountHolders: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company.CampaignManagement {
    public var accountHolders: Adyen.Management.Path.Company.CampaignManagement.AccountHolders { .init(contract: contract, companyId: companyId) }
}

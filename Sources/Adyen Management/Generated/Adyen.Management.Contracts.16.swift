import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct BillingEntities: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var billingEntities: Adyen.Management.Path.Company.BillingEntities { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.BillingEntities {
    public func list(name: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.BillingEntitiesResponse {
        try await self.contract.companies.billingEntities.list(companyId: self.companyId, AdyenManagementContracts1.Companies.BillingEntities.Request.ListQuery(name: name))
    }
}

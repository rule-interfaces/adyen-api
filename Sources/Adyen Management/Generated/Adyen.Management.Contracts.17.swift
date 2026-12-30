import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct Merchants: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var merchants: Adyen.Management.Path.Company.Merchants { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.Merchants {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantResponse {
        try await self.contract.companies.merchants.list(companyId: self.companyId, AdyenManagementContracts1.Companies.Merchants.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize))
    }
}

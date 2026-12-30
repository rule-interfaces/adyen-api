import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Company: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path {
    public func company(_ companyId: String) -> Adyen.Management.Path.Company { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.Company { try await self.contract.companies.get(companyId: self.companyId) }

    public func createNonprofit(
        accountHolderIds: [String],
        searchTerm: String? = nil,
        pageNumber: Int32? = nil,
        pageSize: Int32? = nil,
        goal: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListNonprofitsResponse {
        try await self.contract.companies.createNonprofit(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.Request.CreateNonprofitQuery(searchTerm: searchTerm, pageNumber: pageNumber, pageSize: pageSize, goal: goal),
            AdyenManagementContracts1.Companies.Request.CreateNonprofit(accountHolderIds: accountHolderIds)
        )
    }
}

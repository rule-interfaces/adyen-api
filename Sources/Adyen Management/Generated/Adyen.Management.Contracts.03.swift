import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Companies: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path {
    public var companies: Adyen.Management.Path.Companies { .init(contract: contract) }
}

extension Adyen.Management.Path.Companies {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListCompanyResponse {
        try await self.contract.companies.list(AdyenManagementContracts1.Companies.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize))
    }
}

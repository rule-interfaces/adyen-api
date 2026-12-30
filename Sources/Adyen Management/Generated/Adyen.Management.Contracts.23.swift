import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct TerminalProducts: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var terminalProducts: Adyen.Management.Path.Company.TerminalProducts { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.TerminalProducts {
    public func list(country: String, terminalModelId: String? = nil, offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalProductsResponse {
        try await self.contract.companies.terminalProducts.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.TerminalProducts.Request.ListQuery(country: country, terminalModelId: terminalModelId, offset: offset, limit: limit)
        )
    }
}

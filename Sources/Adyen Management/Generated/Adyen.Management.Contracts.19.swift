import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct TerminalActions: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var terminalActions: Adyen.Management.Path.Company.TerminalActions { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.TerminalActions {
    public func list(
        pageNumber: Int32? = nil,
        pageSize: Int32? = nil,
        status: String? = nil,
        type: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListExternalTerminalActionsResponse {
        try await self.contract.companies.terminalActions.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.TerminalActions.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, status: status, type: type)
        )
    }
}

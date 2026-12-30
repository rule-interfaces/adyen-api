import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct TerminalAction: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let actionId: String
    }
}

extension Adyen.Management.Path.Company {
    public func terminalAction(_ actionId: String) -> Adyen.Management.Path.Company.TerminalAction { .init(contract: contract, companyId: companyId, actionId: actionId) }
}

extension Adyen.Management.Path.Company.TerminalAction {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.ExternalTerminalAction {
        try await self.contract.companies.terminalActions.get(companyId: self.companyId, actionId: self.actionId)
    }
}

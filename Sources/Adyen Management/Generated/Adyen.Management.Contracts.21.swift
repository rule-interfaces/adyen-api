import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct TerminalModels: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var terminalModels: Adyen.Management.Path.Company.TerminalModels { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.TerminalModels {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalModelsResponse { try await self.contract.companies.terminalModels.list(companyId: self.companyId) }
}

import Adyen_Management_Contracts_1
public import Adyen_Management_Types
public import JSON

extension Adyen.Management.Path.Company.TerminalThemes {
    public struct Unapply: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company.TerminalThemes {
    public var unapply: Adyen.Management.Path.Company.TerminalThemes.Unapply { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.TerminalThemes.Unapply {
    public func callAsFunction() async throws(Adyen.Management.Failure) -> JSON { try await self.contract.companies.terminalThemes.unapply(companyId: self.companyId) }
}

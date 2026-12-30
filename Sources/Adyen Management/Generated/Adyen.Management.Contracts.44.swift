public import Adyen_Management_Contracts_1

extension Adyen.Management.Path.Company {
    public struct TerminalTheme: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Company {
    public func terminalTheme(_ id: String) -> Adyen.Management.Path.Company.TerminalTheme { .init(contract: contract, companyId: companyId, id: id) }
}

extension Adyen.Management.Path.Company.TerminalTheme {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeWithAssetDetails { try await self.contract.companies.terminalThemes.get(companyId: self.companyId, id: self.id) }

    public func update(
        mode: AdyenManagementContracts1.Companies.TerminalThemes.Request.Update.Mode? = nil,
        name: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.UpdateThemeResponse {
        try await self.contract.companies.terminalThemes.update(companyId: self.companyId, id: self.id, AdyenManagementContracts1.Companies.TerminalThemes.Request.Update(mode: mode, name: name))
    }

    public func delete() async throws(Adyen.Management.Failure) { try await self.contract.companies.terminalThemes.delete(companyId: self.companyId, id: self.id) }

    public func apply() async throws(Adyen.Management.Failure) { try await self.contract.companies.terminalThemes.apply(companyId: self.companyId, id: self.id) }
}

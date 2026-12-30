public import Adyen_Management_Contracts_1

extension Adyen.Management.Path.Company {
    public struct TerminalThemes: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var terminalThemes: Adyen.Management.Path.Company.TerminalThemes { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.TerminalThemes {
    public func list(pageSize: Int32? = nil, page: Int32? = nil, search: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListThemesResponse {
        try await self.contract.companies.terminalThemes.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.TerminalThemes.Request.ListQuery(pageSize: pageSize, page: page, search: search)
        )
    }

    public func create(mode: AdyenManagementContracts1.Companies.TerminalThemes.Request.Create.Mode, name: String) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateThemeResponse {
        try await self.contract.companies.terminalThemes.create(companyId: self.companyId, AdyenManagementContracts1.Companies.TerminalThemes.Request.Create(mode: mode, name: name))
    }
}

public import Adyen_Management_Contracts_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Adyen.Management.Path.Company.TerminalTheme {
    public struct Assets: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Company.TerminalTheme {
    public var assets: Adyen.Management.Path.Company.TerminalTheme.Assets { .init(contract: contract, companyId: companyId, id: id) }
}

extension Adyen.Management.Path.Company.TerminalTheme.Assets {
    public func create(
        type: AdyenManagementContracts1.Companies.TerminalThemes.Assets.Request.CreateQuery.TypeValue,
        model: AdyenManagementContracts1.Companies.TerminalThemes.Assets.Request.CreateQuery.Model,
        file: HTTP.Body.Multipart.File
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeAsset {
        try await self.contract.companies.terminalThemes.assets.create(
            companyId: self.companyId,
            id: self.id,
            AdyenManagementContracts1.Companies.TerminalThemes.Assets.Request.CreateQuery(type: type, model: model),
            AdyenManagementContracts1.Companies.TerminalThemes.Assets.Request.Create(file: file)
        )
    }

    public func delete(
        type: AdyenManagementContracts1.Companies.TerminalThemes.Assets.Request.DeleteQuery.TypeValue,
        model: AdyenManagementContracts1.Companies.TerminalThemes.Assets.Request.DeleteQuery.Model
    ) async throws(Adyen.Management.Failure) {
        try await self.contract.companies.terminalThemes.assets.delete(
            companyId: self.companyId,
            id: self.id,
            AdyenManagementContracts1.Companies.TerminalThemes.Assets.Request.DeleteQuery(type: type, model: model)
        )
    }
}

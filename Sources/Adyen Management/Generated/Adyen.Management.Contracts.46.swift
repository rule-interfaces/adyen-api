public import Adyen_Management_Contracts_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Adyen.Management.Path.Company.TerminalTheme.Assets {
    public struct Replace: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Company.TerminalTheme.Assets {
    public var replace: Adyen.Management.Path.Company.TerminalTheme.Assets.Replace { .init(contract: contract, companyId: companyId, id: id) }
}

extension Adyen.Management.Path.Company.TerminalTheme.Assets.Replace {
    public func callAsFunction(
        type: AdyenManagementContracts1.Companies.TerminalThemes.Assets.Replace.RequestValues.CallAsFunctionQuery.TypeValue,
        model: AdyenManagementContracts1.Companies.TerminalThemes.Assets.Replace.RequestValues.CallAsFunctionQuery.Model,
        file: HTTP.Body.Multipart.File
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeAsset {
        try await self.contract.companies.terminalThemes.assets.replace(
            companyId: self.companyId,
            id: self.id,
            AdyenManagementContracts1.Companies.TerminalThemes.Assets.Replace.RequestValues.CallAsFunctionQuery(type: type, model: model),
            AdyenManagementContracts1.Companies.TerminalThemes.Assets.Replace.RequestValues.CallAsFunction(file: file)
        )
    }
}

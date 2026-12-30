public import Adyen_Management_Contracts_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Adyen.Management.Path.Merchant.TerminalTheme {
    public struct Assets: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Merchant.TerminalTheme {
    public var assets: Adyen.Management.Path.Merchant.TerminalTheme.Assets { .init(contract: contract, merchantId: merchantId, id: id) }
}

extension Adyen.Management.Path.Merchant.TerminalTheme.Assets {
    public func create(
        type: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.TypeValue,
        model: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.Model,
        file: HTTP.Body.Multipart.File
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeAsset {
        try await self.contract.merchants.terminalThemes.assets.create(
            merchantId: self.merchantId,
            id: self.id,
            AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery(type: type, model: model),
            AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.Create(file: file)
        )
    }

    public func delete(
        type: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.TypeValue,
        model: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.Model
    ) async throws(Adyen.Management.Failure) {
        try await self.contract.merchants.terminalThemes.assets.delete(
            merchantId: self.merchantId,
            id: self.id,
            AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery(type: type, model: model)
        )
    }
}

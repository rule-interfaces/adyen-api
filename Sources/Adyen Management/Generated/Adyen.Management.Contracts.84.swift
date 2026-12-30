public import Adyen_Management_Contracts_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Adyen.Management.Path.Merchant.TerminalTheme.Assets {
    public struct Replace: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Merchant.TerminalTheme.Assets {
    public var replace: Adyen.Management.Path.Merchant.TerminalTheme.Assets.Replace { .init(contract: contract, merchantId: merchantId, id: id) }
}

extension Adyen.Management.Path.Merchant.TerminalTheme.Assets.Replace {
    public func callAsFunction(
        type: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace.RequestValues.CallAsFunctionQuery.TypeValue,
        model: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace.RequestValues.CallAsFunctionQuery.Model,
        file: HTTP.Body.Multipart.File
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeAsset {
        try await self.contract.merchants.terminalThemes.assets.replace(
            merchantId: self.merchantId,
            id: self.id,
            AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace.RequestValues.CallAsFunctionQuery(type: type, model: model),
            AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace.RequestValues.CallAsFunction(file: file)
        )
    }
}

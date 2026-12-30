public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant {
    public struct TerminalTheme: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func terminalTheme(_ id: String) -> Adyen.Management.Path.Merchant.TerminalTheme { .init(contract: contract, merchantId: merchantId, id: id) }
}

extension Adyen.Management.Path.Merchant.TerminalTheme {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeWithAssetDetails {
        try await self.contract.merchants.terminalThemes.get(merchantId: self.merchantId, id: self.id)
    }

    public func update(
        mode: AdyenManagementContracts2.Merchants.TerminalThemes.Request.Update.Mode? = nil,
        name: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.UpdateThemeResponse {
        try await self.contract.merchants.terminalThemes.update(merchantId: self.merchantId, id: self.id, AdyenManagementContracts2.Merchants.TerminalThemes.Request.Update(mode: mode, name: name))
    }

    public func delete() async throws(Adyen.Management.Failure) { try await self.contract.merchants.terminalThemes.delete(merchantId: self.merchantId, id: self.id) }

    public func apply() async throws(Adyen.Management.Failure) { try await self.contract.merchants.terminalThemes.apply(merchantId: self.merchantId, id: self.id) }
}

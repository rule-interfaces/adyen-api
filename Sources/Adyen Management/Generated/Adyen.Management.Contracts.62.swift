public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant {
    public struct TerminalThemes: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var terminalThemes: Adyen.Management.Path.Merchant.TerminalThemes { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.TerminalThemes {
    public func list(pageSize: Int32? = nil, page: Int32? = nil, search: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListThemesResponse {
        try await self.contract.merchants.terminalThemes.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.TerminalThemes.Request.ListQuery(pageSize: pageSize, page: page, search: search)
        )
    }

    public func create(mode: AdyenManagementContracts2.Merchants.TerminalThemes.Request.Create.Mode, name: String) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateThemeResponse {
        try await self.contract.merchants.terminalThemes.create(merchantId: self.merchantId, AdyenManagementContracts2.Merchants.TerminalThemes.Request.Create(mode: mode, name: name))
    }
}

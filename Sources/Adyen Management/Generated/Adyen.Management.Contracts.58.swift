import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct TerminalProducts: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var terminalProducts: Adyen.Management.Path.Merchant.TerminalProducts { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.TerminalProducts {
    public func list(country: String, terminalModelId: String? = nil, offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalProductsResponse {
        try await self.contract.merchants.terminalProducts.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.TerminalProducts.Request.ListQuery(country: country, terminalModelId: terminalModelId, offset: offset, limit: limit)
        )
    }
}

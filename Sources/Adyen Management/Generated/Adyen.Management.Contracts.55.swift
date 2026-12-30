import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct TerminalLogos: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var terminalLogos: Adyen.Management.Path.Merchant.TerminalLogos { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.TerminalLogos {
    public func get(model: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.merchants.terminalLogos.get(merchantId: self.merchantId, AdyenManagementContracts2.Merchants.TerminalLogos.Request.GetQuery(model: model))
    }

    public func update(model: String, data: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.merchants.terminalLogos.update(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.TerminalLogos.Request.UpdateQuery(model: model),
            AdyenManagementContracts2.Merchants.TerminalLogos.Request.Update(data: data)
        )
    }
}

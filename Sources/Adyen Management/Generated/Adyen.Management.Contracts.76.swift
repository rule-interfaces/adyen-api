import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant.StoreWithReference {
    public struct TerminalLogos: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let reference: String
    }
}

extension Adyen.Management.Path.Merchant.StoreWithReference {
    public var terminalLogos: Adyen.Management.Path.Merchant.StoreWithReference.TerminalLogos { .init(contract: contract, merchantId: merchantId, reference: reference) }
}

extension Adyen.Management.Path.Merchant.StoreWithReference.TerminalLogos {
    public func get(model: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.merchants.stores.terminalLogos.get(
            merchantId: self.merchantId,
            reference: self.reference,
            AdyenManagementContracts2.Merchants.Stores.TerminalLogos.Request.GetQuery(model: model)
        )
    }

    public func update(model: String, data: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.merchants.stores.terminalLogos.update(
            merchantId: self.merchantId,
            reference: self.reference,
            AdyenManagementContracts2.Merchants.Stores.TerminalLogos.Request.UpdateQuery(model: model),
            AdyenManagementContracts2.Merchants.Stores.TerminalLogos.Request.Update(data: data)
        )
    }
}

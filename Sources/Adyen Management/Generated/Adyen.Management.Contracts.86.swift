import Adyen_Management_Contracts_3
public import Adyen_Management_Types

extension Adyen.Management.Path.Store {
    public struct TerminalLogos: Sendable {
        package let contract: AdyenManagementContracts.API
        package let storeId: String
    }
}

extension Adyen.Management.Path.Store {
    public var terminalLogos: Adyen.Management.Path.Store.TerminalLogos { .init(contract: contract, storeId: storeId) }
}

extension Adyen.Management.Path.Store.TerminalLogos {
    public func get(model: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.stores.terminalLogos.get(storeId: self.storeId, AdyenManagementContracts3.Stores.TerminalLogos.Request.GetQuery(model: model))
    }

    public func update(model: String, data: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.stores.terminalLogos.update(
            storeId: self.storeId,
            AdyenManagementContracts3.Stores.TerminalLogos.Request.UpdateQuery(model: model),
            AdyenManagementContracts3.Stores.TerminalLogos.Request.Update(data: data)
        )
    }
}

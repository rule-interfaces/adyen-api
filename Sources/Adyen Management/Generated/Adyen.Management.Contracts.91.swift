import Adyen_Management_Contracts_3
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Terminal: Sendable {
        package let contract: AdyenManagementContracts.API
        package let terminalId: String
    }
}

extension Adyen.Management.Path {
    public func terminal(_ terminalId: String) -> Adyen.Management.Path.Terminal { .init(contract: contract, terminalId: terminalId) }
}

extension Adyen.Management.Path.Terminal {
    public func reassign(companyId: String? = nil, inventory: Bool? = nil, merchantId: String? = nil, storeId: String? = nil) async throws(Adyen.Management.Failure) {
        try await self.contract.terminals.reassign(
            terminalId: self.terminalId,
            AdyenManagementContracts3.Terminals.Request.Reassign(companyId: companyId, inventory: inventory, merchantId: merchantId, storeId: storeId)
        )
    }
}

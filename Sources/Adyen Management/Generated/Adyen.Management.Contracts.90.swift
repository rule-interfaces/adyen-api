import Adyen_Management_Contracts_3
public import Adyen_Management_Types

extension Adyen.Management.Path.Store {
    public struct TerminalTheme: Sendable {
        package let contract: AdyenManagementContracts.API
        package let storeId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Store {
    public func terminalTheme(_ id: String) -> Adyen.Management.Path.Store.TerminalTheme { .init(contract: contract, storeId: storeId, id: id) }
}

extension Adyen.Management.Path.Store.TerminalTheme {
    public func apply() async throws(Adyen.Management.Failure) { try await self.contract.stores.terminalThemes.apply(storeId: self.storeId, id: self.id) }
}

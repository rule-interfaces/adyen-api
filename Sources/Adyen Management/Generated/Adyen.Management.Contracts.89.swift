import Adyen_Management_Contracts_3
public import Adyen_Management_Types
public import JSON

extension Adyen.Management.Path.Store.TerminalThemes {
    public struct Unapply: Sendable {
        package let contract: AdyenManagementContracts.API
        package let storeId: String
    }
}

extension Adyen.Management.Path.Store.TerminalThemes {
    public var unapply: Adyen.Management.Path.Store.TerminalThemes.Unapply { .init(contract: contract, storeId: storeId) }
}

extension Adyen.Management.Path.Store.TerminalThemes.Unapply {
    public func callAsFunction() async throws(Adyen.Management.Failure) -> JSON { try await self.contract.stores.terminalThemes.unapply(storeId: self.storeId) }
}

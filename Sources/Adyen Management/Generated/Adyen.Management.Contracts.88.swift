public import Adyen_Management_Types

extension Adyen.Management.Path.Store {
    public struct TerminalThemes: Sendable {
        package let contract: AdyenManagementContracts.API
        package let storeId: String
    }
}

extension Adyen.Management.Path.Store {
    public var terminalThemes: Adyen.Management.Path.Store.TerminalThemes { .init(contract: contract, storeId: storeId) }
}

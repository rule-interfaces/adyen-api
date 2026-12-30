public import Adyen_Management_Types

extension Adyen.Management.Path.Terminal {
    public struct TerminalThemes: Sendable {
        package let contract: AdyenManagementContracts.API
        package let terminalId: String
    }
}

extension Adyen.Management.Path.Terminal {
    public var terminalThemes: Adyen.Management.Path.Terminal.TerminalThemes { .init(contract: contract, terminalId: terminalId) }
}

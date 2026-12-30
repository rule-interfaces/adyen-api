import Adyen_Management_Contracts_3
public import Adyen_Management_Types

extension Adyen.Management.Path.Terminal {
    public struct TerminalTheme: Sendable {
        package let contract: AdyenManagementContracts.API
        package let terminalId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Terminal {
    public func terminalTheme(_ id: String) -> Adyen.Management.Path.Terminal.TerminalTheme { .init(contract: contract, terminalId: terminalId, id: id) }
}

extension Adyen.Management.Path.Terminal.TerminalTheme {
    public func apply() async throws(Adyen.Management.Failure) { try await self.contract.terminals.terminalThemes.apply(terminalId: self.terminalId, id: self.id) }
}

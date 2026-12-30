import Adyen_Management_Contracts_3
public import Adyen_Management_Types
public import JSON

extension Adyen.Management.Path.Terminal.TerminalThemes {
    public struct Unapply: Sendable {
        package let contract: AdyenManagementContracts.API
        package let terminalId: String
    }
}

extension Adyen.Management.Path.Terminal.TerminalThemes {
    public var unapply: Adyen.Management.Path.Terminal.TerminalThemes.Unapply { .init(contract: contract, terminalId: terminalId) }
}

extension Adyen.Management.Path.Terminal.TerminalThemes.Unapply {
    public func callAsFunction() async throws(Adyen.Management.Failure) -> JSON { try await self.contract.terminals.terminalThemes.unapply(terminalId: self.terminalId) }
}

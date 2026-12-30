import Adyen_Management_Contracts_3
public import Adyen_Management_Types

extension Adyen.Management.Path.Terminal {
    public struct TerminalLogos: Sendable {
        package let contract: AdyenManagementContracts.API
        package let terminalId: String
    }
}

extension Adyen.Management.Path.Terminal {
    public var terminalLogos: Adyen.Management.Path.Terminal.TerminalLogos { .init(contract: contract, terminalId: terminalId) }
}

extension Adyen.Management.Path.Terminal.TerminalLogos {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.Logo { try await self.contract.terminals.terminalLogos.get(terminalId: self.terminalId) }

    public func update(data: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.terminals.terminalLogos.update(terminalId: self.terminalId, AdyenManagementContracts3.Terminals.TerminalLogos.Request.Update(data: data))
    }
}

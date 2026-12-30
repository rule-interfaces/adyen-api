public import Adyen_Terminal_Management_Types

extension Adyen.Terminal.Management.Path {
    public struct FindTerminal: Sendable {
        package let contract: AdyenTerminalManagementContracts.API
    }
}

extension Adyen.Terminal.Management.Path {
    public var findTerminal: Adyen.Terminal.Management.Path.FindTerminal { .init(contract: contract) }
}

extension Adyen.Terminal.Management.Path.FindTerminal {
    @available(*, deprecated, message: "Use GET [/terminals](https://docs.adyen.com/api-explorer/Management/latest/get/terminals), specifying the unique terminal ID as a query parameter.")
    public func callAsFunction(terminal: String) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.FindTerminalResponse {
        try await self.contract.findTerminal(AdyenTerminalManagementContracts.API.FindTerminal.RequestValues.CallAsFunction(terminal: terminal))
    }
}

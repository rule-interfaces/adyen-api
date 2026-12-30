public import Adyen_Terminal_Management_Types

extension Adyen.Terminal.Management.Path {
    public struct AssignTerminals: Sendable {
        package let contract: AdyenTerminalManagementContracts.API
    }
}

extension Adyen.Terminal.Management.Path {
    public var assignTerminals: Adyen.Terminal.Management.Path.AssignTerminals { .init(contract: contract) }
}

extension Adyen.Terminal.Management.Path.AssignTerminals {
    @available(*, deprecated, message: "Use POST [/terminals/{terminalId}/reassign](https://docs.adyen.com/api-explorer/Management/latest/post/terminals/(terminalId)/reassign).")
    public func callAsFunction(
        companyAccount: String,
        terminals: [String],
        merchantAccount: String? = nil,
        merchantInventory: Bool? = nil,
        store: String? = nil
    ) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.AssignTerminalsResponse {
        try await self.contract.assignTerminals(
            AdyenTerminalManagementContracts.API.AssignTerminals.RequestValues.CallAsFunction(
                companyAccount: companyAccount,
                terminals: terminals,
                merchantAccount: merchantAccount,
                merchantInventory: merchantInventory,
                store: store
            )
        )
    }
}

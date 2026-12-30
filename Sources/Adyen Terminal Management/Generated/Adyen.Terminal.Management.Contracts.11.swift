public import Adyen_Terminal_Management_Types

extension Adyen.Terminal.Management.Path {
    public struct GetTerminalDetails: Sendable {
        package let contract: AdyenTerminalManagementContracts.API
    }
}

extension Adyen.Terminal.Management.Path {
    public var getTerminalDetails: Adyen.Terminal.Management.Path.GetTerminalDetails { .init(contract: contract) }
}

extension Adyen.Terminal.Management.Path.GetTerminalDetails {
    @available(
        *,
        deprecated,
        message:
            "Use GET [/terminals](https://docs.adyen.com/api-explorer/Management/latest/get/terminals). For the details of a store, use GET [/stores/{storeId}](https://docs.adyen.com/api-explorer/Management/latest/get/stores/(storeId))."
    )
    public func callAsFunction(terminal: String) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.GetTerminalDetailsResponse {
        try await self.contract.getTerminalDetails(AdyenTerminalManagementContracts.API.GetTerminalDetails.RequestValues.CallAsFunction(terminal: terminal))
    }
}

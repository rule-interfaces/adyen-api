public import Adyen_Terminal_Management_Types

extension Adyen.Terminal.Management.Path {
    public struct GetTerminalsUnderAccount: Sendable {
        package let contract: AdyenTerminalManagementContracts.API
    }
}

extension Adyen.Terminal.Management.Path {
    public var getTerminalsUnderAccount: Adyen.Terminal.Management.Path.GetTerminalsUnderAccount { .init(contract: contract) }
}

extension Adyen.Terminal.Management.Path.GetTerminalsUnderAccount {
    @available(*, deprecated, message: "Use GET [/terminals](https://docs.adyen.com/api-explorer/Management/latest/get/terminals).")
    public func callAsFunction(
        companyAccount: String,
        merchantAccount: String? = nil,
        store: String? = nil
    ) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.GetTerminalsUnderAccountResponse {
        try await self.contract.getTerminalsUnderAccount(
            AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount.RequestValues.CallAsFunction(companyAccount: companyAccount, merchantAccount: merchantAccount, store: store)
        )
    }
}

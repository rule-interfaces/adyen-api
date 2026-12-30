public import Adyen_Terminal_Management_Types

extension Adyen.Terminal.Management.Path {
    public struct GetStoresUnderAccount: Sendable {
        package let contract: AdyenTerminalManagementContracts.API
    }
}

extension Adyen.Terminal.Management.Path {
    public var getStoresUnderAccount: Adyen.Terminal.Management.Path.GetStoresUnderAccount { .init(contract: contract) }
}

extension Adyen.Terminal.Management.Path.GetStoresUnderAccount {
    @available(*, deprecated, message: "Use GET [/stores](https://docs.adyen.com/api-explorer/Management/latest/get/stores).")
    public func callAsFunction(companyAccount: String, merchantAccount: String? = nil) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.GetStoresUnderAccountResponse {
        try await self.contract.getStoresUnderAccount(
            AdyenTerminalManagementContracts.API.GetStoresUnderAccount.RequestValues.CallAsFunction(companyAccount: companyAccount, merchantAccount: merchantAccount)
        )
    }
}

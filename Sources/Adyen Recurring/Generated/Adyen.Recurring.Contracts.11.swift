public import Adyen_Recurring_Types

extension Adyen.Recurring.Path {
    public struct DisablePermit: Sendable {
        package let contract: AdyenRecurringContracts.API
    }
}

extension Adyen.Recurring.Path {
    public var disablePermit: Adyen.Recurring.Path.DisablePermit { .init(contract: contract) }
}

extension Adyen.Recurring.Path.DisablePermit {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(merchantAccount: String, token: String) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.DisablePermitResult {
        try await self.contract.disablePermit(AdyenRecurringContracts.API.DisablePermit.RequestValues.CallAsFunction(merchantAccount: merchantAccount, token: token))
    }
}

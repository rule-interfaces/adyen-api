public import Adyen_Recurring_Types

extension Adyen.Recurring.Path {
    public struct Disable: Sendable {
        package let contract: AdyenRecurringContracts.API
    }
}

extension Adyen.Recurring.Path {
    public var disable: Adyen.Recurring.Path.Disable { .init(contract: contract) }
}

extension Adyen.Recurring.Path.Disable {
    public func callAsFunction(
        merchantAccount: String,
        shopperReference: String,
        contract: String? = nil,
        recurringDetailReference: String? = nil
    ) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.DisableResult {
        try await self.contract.disable(
            AdyenRecurringContracts.API.Disable.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                shopperReference: shopperReference,
                contract: contract,
                recurringDetailReference: recurringDetailReference
            )
        )
    }
}

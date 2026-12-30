public import Adyen_Recurring_Types

extension Adyen.Recurring.Path {
    public struct ListRecurringDetails: Sendable {
        package let contract: AdyenRecurringContracts.API
    }
}

extension Adyen.Recurring.Path {
    public var listRecurringDetails: Adyen.Recurring.Path.ListRecurringDetails { .init(contract: contract) }
}

extension Adyen.Recurring.Path.ListRecurringDetails {
    public func callAsFunction(
        merchantAccount: String,
        shopperReference: String,
        recurring: Adyen.Recurring.RecurringContract? = nil
    ) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.RecurringDetailsResult {
        try await self.contract.listRecurringDetails(
            AdyenRecurringContracts.API.ListRecurringDetails.RequestValues.CallAsFunction(merchantAccount: merchantAccount, shopperReference: shopperReference, recurring: recurring)
        )
    }
}

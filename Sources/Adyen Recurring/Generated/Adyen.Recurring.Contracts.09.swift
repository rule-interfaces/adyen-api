public import Adyen_Recurring_Types

extension Adyen.Recurring.Path {
    public struct CreatePermit: Sendable {
        package let contract: AdyenRecurringContracts.API
    }
}

extension Adyen.Recurring.Path {
    public var createPermit: Adyen.Recurring.Path.CreatePermit { .init(contract: contract) }
}

extension Adyen.Recurring.Path.CreatePermit {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        merchantAccount: String,
        permits: [Adyen.Recurring.Permit],
        recurringDetailReference: String,
        shopperReference: String
    ) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.CreatePermitResult {
        try await self.contract.createPermit(
            AdyenRecurringContracts.API.CreatePermit.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                permits: permits,
                recurringDetailReference: recurringDetailReference,
                shopperReference: shopperReference
            )
        )
    }
}

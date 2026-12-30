public import Adyen_Stored_Value_Types

extension Adyen.Stored.Value.Path {
    public struct Issue: Sendable {
        package let contract: AdyenStoredValueContracts.API
    }
}

extension Adyen.Stored.Value.Path {
    public var issue: Adyen.Stored.Value.Path.Issue { .init(contract: contract) }
}

extension Adyen.Stored.Value.Path.Issue {
    public func callAsFunction(
        merchantAccount: String,
        paymentMethod: [String: String],
        reference: String,
        amount: Adyen.Stored.Value.Amount? = nil,
        recurringDetailReference: String? = nil,
        shopperInteraction: AdyenStoredValueContracts.API.Issue.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperReference: String? = nil,
        store: String? = nil
    ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueIssueResponse {
        try await self.contract.issue(
            AdyenStoredValueContracts.API.Issue.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                paymentMethod: paymentMethod,
                reference: reference,
                amount: amount,
                recurringDetailReference: recurringDetailReference,
                shopperInteraction: shopperInteraction,
                shopperReference: shopperReference,
                store: store
            )
        )
    }
}

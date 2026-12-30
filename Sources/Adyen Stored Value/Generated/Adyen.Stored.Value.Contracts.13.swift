public import Adyen_Stored_Value_Types

extension Adyen.Stored.Value.Path {
    public struct MergeBalance: Sendable {
        package let contract: AdyenStoredValueContracts.API
    }
}

extension Adyen.Stored.Value.Path {
    public var mergeBalance: Adyen.Stored.Value.Path.MergeBalance { .init(contract: contract) }
}

extension Adyen.Stored.Value.Path.MergeBalance {
    public func callAsFunction(
        merchantAccount: String,
        paymentMethod: [String: String],
        reference: String,
        sourcePaymentMethod: [String: String],
        amount: Adyen.Stored.Value.Amount? = nil,
        recurringDetailReference: String? = nil,
        shopperInteraction: AdyenStoredValueContracts.API.MergeBalance.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperReference: String? = nil,
        store: String? = nil
    ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueBalanceMergeResponse {
        try await self.contract.mergeBalance(
            AdyenStoredValueContracts.API.MergeBalance.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                paymentMethod: paymentMethod,
                reference: reference,
                sourcePaymentMethod: sourcePaymentMethod,
                amount: amount,
                recurringDetailReference: recurringDetailReference,
                shopperInteraction: shopperInteraction,
                shopperReference: shopperReference,
                store: store
            )
        )
    }
}

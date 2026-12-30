public import Adyen_Stored_Value_Types

extension Adyen.Stored.Value.Path {
    public struct CheckBalance: Sendable {
        package let contract: AdyenStoredValueContracts.API
    }
}

extension Adyen.Stored.Value.Path {
    public var checkBalance: Adyen.Stored.Value.Path.CheckBalance { .init(contract: contract) }
}

extension Adyen.Stored.Value.Path.CheckBalance {
    public func callAsFunction(
        merchantAccount: String,
        paymentMethod: [String: String],
        reference: String,
        amount: Adyen.Stored.Value.Amount? = nil,
        recurringDetailReference: String? = nil,
        shopperInteraction: AdyenStoredValueContracts.API.CheckBalance.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperReference: String? = nil,
        store: String? = nil
    ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueBalanceCheckResponse {
        try await self.contract.checkBalance(
            AdyenStoredValueContracts.API.CheckBalance.RequestValues.CallAsFunction(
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

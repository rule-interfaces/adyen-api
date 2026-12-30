public import Adyen_Stored_Value_Types

extension Adyen.Stored.Value.Path {
    public struct Load: Sendable {
        package let contract: AdyenStoredValueContracts.API
    }
}

extension Adyen.Stored.Value.Path {
    public var load: Adyen.Stored.Value.Path.Load { .init(contract: contract) }
}

extension Adyen.Stored.Value.Path.Load {
    public func callAsFunction(
        amount: Adyen.Stored.Value.Amount,
        merchantAccount: String,
        paymentMethod: [String: String],
        reference: String,
        loadType: AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.LoadType? = nil,
        recurringDetailReference: String? = nil,
        shopperInteraction: AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperReference: String? = nil,
        store: String? = nil
    ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueLoadResponse {
        try await self.contract.load(
            AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction(
                amount: amount,
                merchantAccount: merchantAccount,
                paymentMethod: paymentMethod,
                reference: reference,
                loadType: loadType,
                recurringDetailReference: recurringDetailReference,
                shopperInteraction: shopperInteraction,
                shopperReference: shopperReference,
                store: store
            )
        )
    }
}

public import Adyen_Stored_Value_Types

extension Adyen.Stored.Value.Path {
    public struct ChangeStatus: Sendable {
        package let contract: AdyenStoredValueContracts.API
    }
}

extension Adyen.Stored.Value.Path {
    public var changeStatus: Adyen.Stored.Value.Path.ChangeStatus { .init(contract: contract) }
}

extension Adyen.Stored.Value.Path.ChangeStatus {
    public func callAsFunction(
        merchantAccount: String,
        paymentMethod: [String: String],
        reference: String,
        status: AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.Status,
        amount: Adyen.Stored.Value.Amount? = nil,
        recurringDetailReference: String? = nil,
        shopperInteraction: AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperReference: String? = nil,
        store: String? = nil
    ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueStatusChangeResponse {
        try await self.contract.changeStatus(
            AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                paymentMethod: paymentMethod,
                reference: reference,
                status: status,
                amount: amount,
                recurringDetailReference: recurringDetailReference,
                shopperInteraction: shopperInteraction,
                shopperReference: shopperReference,
                store: store
            )
        )
    }
}

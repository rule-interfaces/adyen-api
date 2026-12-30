public import Adyen_Checkout_Types

extension Adyen.Checkout.Path.Orders {
    public struct Cancel: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path.Orders {
    public var cancel: Adyen.Checkout.Path.Orders.Cancel { .init(contract: contract) }
}

extension Adyen.Checkout.Path.Orders.Cancel {
    public func callAsFunction(
        merchantAccount: String,
        order: Adyen.Checkout.EncryptedOrderData,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CancelOrderResponse {
        try await self.contract.orders.cancel(
            AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunctionHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunction(merchantAccount: merchantAccount, order: order)
        )
    }
}

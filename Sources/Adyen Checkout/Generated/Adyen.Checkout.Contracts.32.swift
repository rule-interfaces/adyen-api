public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct Orders: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var orders: Adyen.Checkout.Path.Orders { .init(contract: contract) }
}

extension Adyen.Checkout.Path.Orders {
    public func create(
        amount: Adyen.Checkout.Amount,
        merchantAccount: String,
        reference: String,
        expiresAt: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CreateOrderResponse {
        try await self.contract.orders.create(
            AdyenCheckoutContracts.API.Orders.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Orders.Request.Create(amount: amount, merchantAccount: merchantAccount, reference: reference, expiresAt: expiresAt)
        )
    }
}

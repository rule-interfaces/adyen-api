public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct Forward: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var forward: Adyen.Checkout.Path.Forward { .init(contract: contract) }
}

extension Adyen.Checkout.Path.Forward {
    public func callAsFunction(
        baseUrl: String,
        merchantAccount: String,
        request: Adyen.Checkout.CheckoutOutgoingForwardRequest,
        amount: Adyen.Checkout.Amount? = nil,
        merchantReference: String? = nil,
        options: Adyen.Checkout.CheckoutForwardRequestOptions? = nil,
        paymentMethod: Adyen.Checkout.CheckoutForwardRequestCard? = nil,
        shopperReference: String? = nil,
        storedPaymentMethodId: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CheckoutForwardResponse {
        try await self.contract.forward(
            AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunctionHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunction(
                baseUrl: baseUrl,
                merchantAccount: merchantAccount,
                request: request,
                amount: amount,
                merchantReference: merchantReference,
                options: options,
                paymentMethod: paymentMethod,
                shopperReference: shopperReference,
                storedPaymentMethodId: storedPaymentMethodId
            )
        )
    }
}

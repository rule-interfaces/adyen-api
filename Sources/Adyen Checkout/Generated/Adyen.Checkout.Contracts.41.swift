public import Adyen_Checkout_Types

extension Adyen.Checkout.Path.Paypal {
    public struct UpdateOrder: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path.Paypal {
    public var updateOrder: Adyen.Checkout.Path.Paypal.UpdateOrder { .init(contract: contract) }
}

extension Adyen.Checkout.Path.Paypal.UpdateOrder {
    public func callAsFunction(
        amount: Adyen.Checkout.Amount? = nil,
        deliveryAddress: Adyen.Checkout.DeliveryAddress? = nil,
        deliveryMethods: [Adyen.Checkout.DeliveryMethod]? = nil,
        discountAmount: Adyen.Checkout.Amount? = nil,
        paymentData: String? = nil,
        pspReference: String? = nil,
        sessionId: String? = nil,
        shippingAmount: Adyen.Checkout.Amount? = nil,
        taxTotal: Adyen.Checkout.TaxTotal? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaypalUpdateOrderResponse {
        try await self.contract.paypal.updateOrder(
            AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunctionHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunction(
                amount: amount,
                deliveryAddress: deliveryAddress,
                deliveryMethods: deliveryMethods,
                discountAmount: discountAmount,
                paymentData: paymentData,
                pspReference: pspReference,
                sessionId: sessionId,
                shippingAmount: shippingAmount,
                taxTotal: taxTotal
            )
        )
    }
}

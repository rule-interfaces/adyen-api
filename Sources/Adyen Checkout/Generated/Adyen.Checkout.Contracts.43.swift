public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct StoredPaymentMethods: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var storedPaymentMethods: Adyen.Checkout.Path.StoredPaymentMethods { .init(contract: contract) }
}

extension Adyen.Checkout.Path.StoredPaymentMethods {
    public func list(shopperReference: String? = nil, merchantAccount: String? = nil) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.ListStoredPaymentMethodsResponse {
        try await self.contract.storedPaymentMethods.list(AdyenCheckoutContracts.API.StoredPaymentMethods.Request.ListQuery(shopperReference: shopperReference, merchantAccount: merchantAccount))
    }

    public func create(
        merchantAccount: String,
        paymentMethod: Adyen.Checkout.PaymentMethodToStore,
        recurringProcessingModel: AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create.RecurringProcessingModel,
        shopperReference: String,
        opi: Adyen.Checkout.OpiRequest? = nil,
        shopperEmail: String? = nil,
        shopperIp: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.StoredPaymentMethodResource {
        try await self.contract.storedPaymentMethods.create(
            AdyenCheckoutContracts.API.StoredPaymentMethods.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create(
                merchantAccount: merchantAccount,
                paymentMethod: paymentMethod,
                recurringProcessingModel: recurringProcessingModel,
                shopperReference: shopperReference,
                opi: opi,
                shopperEmail: shopperEmail,
                shopperIp: shopperIp
            )
        )
    }
}

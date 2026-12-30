public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct CardDetails: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var cardDetails: Adyen.Checkout.Path.CardDetails { .init(contract: contract) }
}

extension Adyen.Checkout.Path.CardDetails {
    public func get(
        merchantAccount: String,
        cardNumber: String? = nil,
        countryCode: String? = nil,
        encryptedCardNumber: String? = nil,
        shopperReference: String? = nil,
        storedPaymentMethodId: String? = nil,
        supportedBrands: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CardDetailsResponse {
        try await self.contract.cardDetails.get(
            AdyenCheckoutContracts.API.CardDetails.Request.GetHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.CardDetails.Request.Get(
                merchantAccount: merchantAccount,
                cardNumber: cardNumber,
                countryCode: countryCode,
                encryptedCardNumber: encryptedCardNumber,
                shopperReference: shopperReference,
                storedPaymentMethodId: storedPaymentMethodId,
                supportedBrands: supportedBrands
            )
        )
    }
}

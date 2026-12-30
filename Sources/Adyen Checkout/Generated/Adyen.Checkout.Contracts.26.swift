public import Adyen_Checkout_Types

extension Adyen.Checkout.Path.ApplePay {
    public struct Sessions: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path.ApplePay {
    public var sessions: Adyen.Checkout.Path.ApplePay.Sessions { .init(contract: contract) }
}

extension Adyen.Checkout.Path.ApplePay.Sessions {
    public func create(
        displayName: String,
        domainName: String,
        merchantIdentifier: String,
        validationUrl: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.ApplePaySessionResponse {
        try await self.contract.applePay.sessions.create(
            AdyenCheckoutContracts.API.ApplePay.Sessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.ApplePay.Sessions.Request.Create(displayName: displayName, domainName: domainName, merchantIdentifier: merchantIdentifier, validationUrl: validationUrl)
        )
    }
}

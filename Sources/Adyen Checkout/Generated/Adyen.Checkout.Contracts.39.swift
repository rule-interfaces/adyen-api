public import Adyen_Checkout_Types

extension Adyen.Checkout.Path.Payments {
    public struct Details: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path.Payments {
    public var details: Adyen.Checkout.Path.Payments.Details { .init(contract: contract) }
}

extension Adyen.Checkout.Path.Payments.Details {
    public func submit(
        details: Adyen.Checkout.PaymentCompletionDetails,
        authenticationData: Adyen.Checkout.DetailsRequestAuthenticationData? = nil,
        paymentData: String? = nil,
        threeDsAuthenticationOnly: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentDetailsResponse {
        try await self.contract.payments.details.submit(
            AdyenCheckoutContracts.API.Payments.Details.Request.SubmitHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Payments.Details.Request.Submit(
                details: details,
                authenticationData: authenticationData,
                paymentData: paymentData,
                threeDsAuthenticationOnly: threeDsAuthenticationOnly
            )
        )
    }
}

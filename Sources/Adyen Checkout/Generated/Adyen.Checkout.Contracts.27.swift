public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct Cancels: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var cancels: Adyen.Checkout.Path.Cancels { .init(contract: contract) }
}

extension Adyen.Checkout.Path.Cancels {
    public func create(
        merchantAccount: String,
        paymentReference: String,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        reference: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.StandalonePaymentCancelResponse {
        try await self.contract.cancels.create(
            AdyenCheckoutContracts.API.Cancels.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Cancels.Request.Create(merchantAccount: merchantAccount, paymentReference: paymentReference, applicationInfo: applicationInfo, reference: reference)
        )
    }
}

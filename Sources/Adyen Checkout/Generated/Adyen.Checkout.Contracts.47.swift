public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct PaymentLink: Sendable {
        package let contract: AdyenCheckoutContracts.API
        package let linkId: String
    }
}

extension Adyen.Checkout.Path {
    public func paymentLink(_ linkId: String) -> Adyen.Checkout.Path.PaymentLink { .init(contract: contract, linkId: linkId) }
}

extension Adyen.Checkout.Path.PaymentLink {
    public func get() async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentLinkResponse { try await self.contract.paymentLinks.get(linkId: self.linkId) }

    public func update() async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentLinkResponse {
        try await self.contract.paymentLinks.update(linkId: self.linkId, AdyenCheckoutContracts.API.PaymentLinks.Request.Update())
    }
}

public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct OriginKeys: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var originKeys: Adyen.Checkout.Path.OriginKeys { .init(contract: contract) }
}

extension Adyen.Checkout.Path.OriginKeys {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(originDomains: [String], idempotencyKey: String? = nil) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.UtilityResponse {
        try await self.contract.originKeys.create(
            AdyenCheckoutContracts.API.OriginKeys.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.OriginKeys.Request.Create(originDomains: originDomains)
        )
    }
}

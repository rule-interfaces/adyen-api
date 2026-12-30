public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct ValidateShopperId: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var validateShopperId: Adyen.Checkout.Path.ValidateShopperId { .init(contract: contract) }
}

extension Adyen.Checkout.Path.ValidateShopperId {
    public func callAsFunction(
        merchantAccount: String,
        paymentMethod: Adyen.Checkout.ShopperIdPaymentMethod,
        shopperEmail: String? = nil,
        shopperIp: String? = nil,
        shopperReference: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.ValidateShopperIdResponse {
        try await self.contract.validateShopperId(
            AdyenCheckoutContracts.API.ValidateShopperId.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                paymentMethod: paymentMethod,
                shopperEmail: shopperEmail,
                shopperIp: shopperIp,
                shopperReference: shopperReference
            )
        )
    }
}

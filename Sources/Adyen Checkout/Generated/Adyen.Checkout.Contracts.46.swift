public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct VerifyShopperTaxIdentification: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var verifyShopperTaxIdentification: Adyen.Checkout.Path.VerifyShopperTaxIdentification { .init(contract: contract) }
}

extension Adyen.Checkout.Path.VerifyShopperTaxIdentification {
    public func callAsFunction(
        merchantAccount: String,
        shopperReference: String,
        shopperTaxIdentification: Adyen.Checkout.ShopperTaxIdentification
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.VerifyShopperTaxIdentificationResponse {
        try await self.contract.verifyShopperTaxIdentification(
            AdyenCheckoutContracts.API.VerifyShopperTaxIdentification.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                shopperReference: shopperReference,
                shopperTaxIdentification: shopperTaxIdentification
            )
        )
    }
}

public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct StoredPaymentMethod: Sendable {
        package let contract: AdyenCheckoutContracts.API
        package let storedPaymentMethodId: String
    }
}

extension Adyen.Checkout.Path {
    public func storedPaymentMethod(_ storedPaymentMethodId: String) -> Adyen.Checkout.Path.StoredPaymentMethod { .init(contract: contract, storedPaymentMethodId: storedPaymentMethodId) }
}

extension Adyen.Checkout.Path.StoredPaymentMethod {
    public func delete(shopperReference: String, merchantAccount: String) async throws(Adyen.Checkout.Failure) {
        try await self.contract.storedPaymentMethods.delete(
            storedPaymentMethodId: self.storedPaymentMethodId,
            AdyenCheckoutContracts.API.StoredPaymentMethods.Request.DeleteQuery(shopperReference: shopperReference, merchantAccount: merchantAccount)
        )
    }
}

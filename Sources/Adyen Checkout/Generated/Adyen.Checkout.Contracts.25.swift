public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct ApplePay: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var applePay: Adyen.Checkout.Path.ApplePay { .init(contract: contract) }
}

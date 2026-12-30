public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct Paypal: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var paypal: Adyen.Checkout.Path.Paypal { .init(contract: contract) }
}

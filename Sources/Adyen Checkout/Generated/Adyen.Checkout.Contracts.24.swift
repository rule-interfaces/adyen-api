public import Adyen_Checkout_Types

extension Adyen.Checkout {
    public struct Path: Sendable {
        package let contract: AdyenCheckoutContracts.API

        public init(_ api: AdyenCheckoutContracts.API) { contract = api }
    }
}

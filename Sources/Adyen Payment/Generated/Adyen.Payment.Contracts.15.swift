public import Adyen_Payment_Types

extension Adyen.Payment {
    public struct Path: Sendable {
        package let contract: AdyenPaymentContracts.API

        public init(_ api: AdyenPaymentContracts.API) { contract = api }
    }
}

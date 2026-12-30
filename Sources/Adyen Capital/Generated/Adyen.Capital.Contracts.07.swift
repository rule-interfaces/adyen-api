public import Adyen_Capital_Types

extension Adyen.Capital {
    public struct Path: Sendable {
        package let contract: AdyenCapitalContracts.API

        public init(_ api: AdyenCapitalContracts.API) { contract = api }
    }
}

public import Adyen_Foreign_Exchange_Types

extension Adyen.Foreign.Exchange {
    public struct Path: Sendable {
        package let contract: AdyenForeignExchangeContracts.API

        public init(_ api: AdyenForeignExchangeContracts.API) { contract = api }
    }
}

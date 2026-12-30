public import Adyen_Payout_Types

extension Adyen.Payout {
    public struct Path: Sendable {
        package let contract: AdyenPayoutContracts.API

        public init(_ api: AdyenPayoutContracts.API) { contract = api }
    }
}

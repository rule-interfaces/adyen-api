public import Adyen_Disputes_Types

extension Adyen.Disputes {
    public struct Path: Sendable {
        package let contract: AdyenDisputesContracts.API

        public init(_ api: AdyenDisputesContracts.API) { contract = api }
    }
}

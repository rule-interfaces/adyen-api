public import Adyen_Raise_Disputes_Types

extension Adyen.Raise.Disputes {
    public struct Path: Sendable {
        package let contract: AdyenRaiseDisputesContracts.API

        public init(_ api: AdyenRaiseDisputesContracts.API) { contract = api }
    }
}

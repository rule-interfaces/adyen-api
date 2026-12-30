public import Adyen_Transfers_Types

extension Adyen.Transfers {
    public struct Path: Sendable {
        package let contract: AdyenTransfersContracts.API

        public init(_ api: AdyenTransfersContracts.API) { contract = api }
    }
}

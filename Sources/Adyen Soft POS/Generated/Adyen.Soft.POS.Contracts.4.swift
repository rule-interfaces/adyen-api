public import Adyen_Soft_POS_Types

extension Adyen.Soft.POS {
    public struct Path: Sendable {
        package let contract: AdyenSoftPOSContracts.API

        public init(_ api: AdyenSoftPOSContracts.API) { contract = api }
    }
}

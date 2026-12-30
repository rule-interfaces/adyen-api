public import Adyen_POS_Mobile_Types

extension Adyen.POS.Mobile {
    public struct Path: Sendable {
        package let contract: AdyenPOSMobileContracts.API

        public init(_ api: AdyenPOSMobileContracts.API) { contract = api }
    }
}

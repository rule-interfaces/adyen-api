public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control {
    public struct Path: Sendable {
        package let contract: AdyenBalanceControlContracts.API

        public init(_ api: AdyenBalanceControlContracts.API) { contract = api }
    }
}

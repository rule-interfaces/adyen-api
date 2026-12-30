public import Adyen_Payments_App_Types

extension Adyen.Payments.App {
    public struct Path: Sendable {
        package let contract: AdyenPaymentsAppContracts.API

        public init(_ api: AdyenPaymentsAppContracts.API) { contract = api }
    }
}

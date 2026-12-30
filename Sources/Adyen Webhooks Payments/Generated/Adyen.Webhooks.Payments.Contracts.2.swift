public import Adyen_Webhooks_Payments_Types

extension Adyen.Webhooks.Payments {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksPaymentsContracts.API

        public init(_ api: AdyenWebhooksPaymentsContracts.API) { contract = api }
    }
}

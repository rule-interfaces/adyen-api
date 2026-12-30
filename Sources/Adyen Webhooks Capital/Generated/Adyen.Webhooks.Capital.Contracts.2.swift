public import Adyen_Webhooks_Capital_Types

extension Adyen.Webhooks.Capital {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksCapitalContracts.API

        public init(_ api: AdyenWebhooksCapitalContracts.API) { contract = api }
    }
}

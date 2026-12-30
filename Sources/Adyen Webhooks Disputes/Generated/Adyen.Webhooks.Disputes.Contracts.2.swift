public import Adyen_Webhooks_Disputes_Types

extension Adyen.Webhooks.Disputes {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksDisputesContracts.API

        public init(_ api: AdyenWebhooksDisputesContracts.API) { contract = api }
    }
}

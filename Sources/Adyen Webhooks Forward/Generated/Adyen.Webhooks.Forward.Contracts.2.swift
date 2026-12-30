public import Adyen_Webhooks_Forward_Types

extension Adyen.Webhooks.Forward {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksForwardContracts.API

        public init(_ api: AdyenWebhooksForwardContracts.API) { contract = api }
    }
}

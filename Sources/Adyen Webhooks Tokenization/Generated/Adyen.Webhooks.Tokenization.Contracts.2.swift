public import Adyen_Webhooks_Tokenization_Types

extension Adyen.Webhooks.Tokenization {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksTokenizationContracts.API

        public init(_ api: AdyenWebhooksTokenizationContracts.API) { contract = api }
    }
}

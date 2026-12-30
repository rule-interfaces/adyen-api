public import Adyen_Webhooks_Standard_Types

extension Adyen.Webhooks.Standard {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksStandardContracts.API

        public init(_ api: AdyenWebhooksStandardContracts.API) { contract = api }
    }
}

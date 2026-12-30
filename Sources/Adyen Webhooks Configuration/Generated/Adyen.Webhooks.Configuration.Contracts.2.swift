public import Adyen_Webhooks_Configuration_Types

extension Adyen.Webhooks.Configuration {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksConfigurationContracts.API

        public init(_ api: AdyenWebhooksConfigurationContracts.API) { contract = api }
    }
}

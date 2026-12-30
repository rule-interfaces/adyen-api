public import Adyen_Webhooks_Platforms_Types

extension Adyen.Webhooks.Platforms {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksPlatformsContracts.API

        public init(_ api: AdyenWebhooksPlatformsContracts.API) { contract = api }
    }
}

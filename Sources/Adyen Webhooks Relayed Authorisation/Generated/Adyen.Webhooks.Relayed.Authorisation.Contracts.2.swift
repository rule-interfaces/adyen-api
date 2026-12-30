public import Adyen_Webhooks_Relayed_Authorisation_Types

extension Adyen.Webhooks.Relayed.Authorisation {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksRelayedAuthorisationContracts.API

        public init(_ api: AdyenWebhooksRelayedAuthorisationContracts.API) { contract = api }
    }
}

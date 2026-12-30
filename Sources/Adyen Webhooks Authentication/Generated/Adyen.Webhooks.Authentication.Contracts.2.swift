public import Adyen_Webhooks_Authentication_Types

extension Adyen.Webhooks.Authentication {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksAuthenticationContracts.API

        public init(_ api: AdyenWebhooksAuthenticationContracts.API) { contract = api }
    }
}

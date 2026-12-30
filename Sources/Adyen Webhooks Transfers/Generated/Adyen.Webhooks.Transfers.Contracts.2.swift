public import Adyen_Webhooks_Transfers_Types

extension Adyen.Webhooks.Transfers {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksTransfersContracts.API

        public init(_ api: AdyenWebhooksTransfersContracts.API) { contract = api }
    }
}

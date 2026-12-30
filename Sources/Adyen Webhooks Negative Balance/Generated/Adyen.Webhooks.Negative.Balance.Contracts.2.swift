public import Adyen_Webhooks_Negative_Balance_Types

extension Adyen.Webhooks.Negative.Balance {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksNegativeBalanceContracts.API

        public init(_ api: AdyenWebhooksNegativeBalanceContracts.API) { contract = api }
    }
}

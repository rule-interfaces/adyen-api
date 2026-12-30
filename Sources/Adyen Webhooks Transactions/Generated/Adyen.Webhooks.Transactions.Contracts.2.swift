public import Adyen_Webhooks_Transactions_Types

extension Adyen.Webhooks.Transactions {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksTransactionsContracts.API

        public init(_ api: AdyenWebhooksTransactionsContracts.API) { contract = api }
    }
}

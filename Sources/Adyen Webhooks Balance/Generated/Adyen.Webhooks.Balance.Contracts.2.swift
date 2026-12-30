public import Adyen_Webhooks_Balance_Types

extension Adyen.Webhooks.Balance {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksBalanceContracts.API

        public init(_ api: AdyenWebhooksBalanceContracts.API) { contract = api }
    }
}

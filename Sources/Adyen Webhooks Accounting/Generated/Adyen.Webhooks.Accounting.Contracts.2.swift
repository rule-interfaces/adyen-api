public import Adyen_Webhooks_Accounting_Types

extension Adyen.Webhooks.Accounting {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksAccountingContracts.API

        public init(_ api: AdyenWebhooksAccountingContracts.API) { contract = api }
    }
}

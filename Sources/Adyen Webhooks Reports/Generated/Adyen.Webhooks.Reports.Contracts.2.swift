public import Adyen_Webhooks_Reports_Types

extension Adyen.Webhooks.Reports {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksReportsContracts.API

        public init(_ api: AdyenWebhooksReportsContracts.API) { contract = api }
    }
}

public import Adyen_Webhooks_Management_Types

extension Adyen.Webhooks.Management {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksManagementContracts.API

        public init(_ api: AdyenWebhooksManagementContracts.API) { contract = api }
    }
}

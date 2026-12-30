public import Adyen_Webhooks_Managed_Risk_Types

extension Adyen.Webhooks.Managed.Risk {
    public struct Path: Sendable {
        package let contract: AdyenWebhooksManagedRiskContracts.API

        public init(_ api: AdyenWebhooksManagedRiskContracts.API) { contract = api }
    }
}

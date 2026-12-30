public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform {
    public struct Webhook: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
        package let webhookId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public func webhook(_ webhookId: String) -> Adyen.Configuration.Path.BalancePlatform.Webhook { .init(contract: contract, balancePlatformId: balancePlatformId, webhookId: webhookId) }
}

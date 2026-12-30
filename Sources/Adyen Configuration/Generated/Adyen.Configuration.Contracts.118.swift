public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform.Webhook {
    public struct Settings: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
        package let webhookId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform.Webhook {
    public var settings: Adyen.Configuration.Path.BalancePlatform.Webhook.Settings { .init(contract: contract, balancePlatformId: balancePlatformId, webhookId: webhookId) }
}

extension Adyen.Configuration.Path.BalancePlatform.Webhook.Settings {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.WebhookSettings {
        try await self.contract.balancePlatforms.webhooks.settings.list(balancePlatformId: self.balancePlatformId, webhookId: self.webhookId)
    }

    public func create(
        currency: String,
        status: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.Status,
        target: Adyen.Configuration.Target,
        conditions: [Adyen.Configuration.Condition]? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceWebhookSetting {
        try await self.contract.balancePlatforms.webhooks.settings.create(
            balancePlatformId: self.balancePlatformId,
            webhookId: self.webhookId,
            AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create(currency: currency, status: status, target: target, conditions: conditions)
        )
    }
}

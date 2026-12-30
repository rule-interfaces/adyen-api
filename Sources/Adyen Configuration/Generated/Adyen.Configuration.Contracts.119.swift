public import Adyen_Configuration_Types
public import JSON

extension Adyen.Configuration.Path.BalancePlatform.Webhook {
    public struct Setting: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
        package let webhookId: String
        package let settingId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform.Webhook {
    public func setting(_ settingId: String) -> Adyen.Configuration.Path.BalancePlatform.Webhook.Setting {
        .init(contract: contract, balancePlatformId: balancePlatformId, webhookId: webhookId, settingId: settingId)
    }
}

extension Adyen.Configuration.Path.BalancePlatform.Webhook.Setting {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceWebhookSetting {
        try await self.contract.balancePlatforms.webhooks.settings.get(balancePlatformId: self.balancePlatformId, webhookId: self.webhookId, settingId: self.settingId)
    }

    public func update(
        conditions: [Adyen.Configuration.Condition]? = nil,
        currency: String? = nil,
        status: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update.Status? = nil,
        target: Adyen.Configuration.TargetUpdate? = nil,
        type: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceWebhookSetting {
        try await self.contract.balancePlatforms.webhooks.settings.update(
            balancePlatformId: self.balancePlatformId,
            webhookId: self.webhookId,
            settingId: self.settingId,
            AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update(conditions: conditions, currency: currency, status: status, target: target, type: type)
        )
    }

    public func delete() async throws(Adyen.Configuration.Failure) -> JSON {
        try await self.contract.balancePlatforms.webhooks.settings.delete(balancePlatformId: self.balancePlatformId, webhookId: self.webhookId, settingId: self.settingId)
    }
}

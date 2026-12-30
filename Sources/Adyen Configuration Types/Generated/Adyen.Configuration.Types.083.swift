import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookSettings: Hashable, Sendable, JSON.Coded {
        @Named("webhookSettings")
        public var webhookSettings: [Adyen.Configuration.BalanceWebhookSetting]?

        public init(webhookSettings: [Adyen.Configuration.BalanceWebhookSetting]? = nil) {
            self.webhookSettings = webhookSettings
        }
    }
}

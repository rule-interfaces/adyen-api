import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTopUpAmount: Hashable, Sendable, JSON.Coded {
        @Named("fixedAmount")
        public var fixedAmount: Adyen.Webhooks.Configuration.WebhookAmount?
        @Named("targetAmount")
        public var targetAmount: Adyen.Webhooks.Configuration.WebhookAmount?

        public init(fixedAmount: Adyen.Webhooks.Configuration.WebhookAmount? = nil, targetAmount: Adyen.Webhooks.Configuration.WebhookAmount? = nil) {
            self.fixedAmount = fixedAmount
            self.targetAmount = targetAmount
        }
    }
}

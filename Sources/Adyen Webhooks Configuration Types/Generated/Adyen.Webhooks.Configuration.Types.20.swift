public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpUpdatedWebhookData: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("webhookTopUpConfiguration")
        public var webhookTopUpConfiguration: Adyen.Webhooks.Configuration.WebhookTopUpConfigurationUpdated
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?

        public init(
            accountId: String,
            webhookTopUpConfiguration: Adyen.Webhooks.Configuration.WebhookTopUpConfigurationUpdated,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil
        ) {
            self.accountId = accountId
            self.webhookTopUpConfiguration = webhookTopUpConfiguration
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.id = id
        }
    }
}

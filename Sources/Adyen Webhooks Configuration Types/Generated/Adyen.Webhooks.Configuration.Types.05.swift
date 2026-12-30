public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpConfigurationUpdatedEventRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.TopUpUpdatedWebhookData
        public var environment: String
        public let type: Adyen.Webhooks.Configuration.TopUpConfigurationUpdatedEventRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: Adyen.Webhooks.Configuration.TopUpUpdatedWebhookData, environment: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = .balancePlatformBalanceAccountRecurringTopUpUpdated
        }

        private init(
            data: Adyen.Webhooks.Configuration.TopUpUpdatedWebhookData,
            environment: String,
            type: Adyen.Webhooks.Configuration.TopUpConfigurationUpdatedEventRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.TopUpConfigurationUpdatedEventRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Configuration.TopUpConfigurationUpdatedEventRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balancePlatformBalanceAccountRecurringTopUpUpdated = "balancePlatform.balanceAccount.recurringTopUp.updated"
    }
}

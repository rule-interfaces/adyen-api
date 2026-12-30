public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPayoutAutoApplicationNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.AccountPayoutAutoApplicationWebhookData
        public var environment: String
        public let type: Adyen.Webhooks.Configuration.AccountPayoutAutoApplicationNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: Adyen.Webhooks.Configuration.AccountPayoutAutoApplicationWebhookData, environment: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = .balancePlatformBalanceAccountPayoutScheduleAutoApplicationFailed
        }

        private init(
            data: Adyen.Webhooks.Configuration.AccountPayoutAutoApplicationWebhookData,
            environment: String,
            type: Adyen.Webhooks.Configuration.AccountPayoutAutoApplicationNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.AccountPayoutAutoApplicationNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Configuration.AccountPayoutAutoApplicationNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balancePlatformBalanceAccountPayoutScheduleAutoApplicationFailed = "balancePlatform.balanceAccountPayoutScheduleAutoApplication.failed"
    }
}

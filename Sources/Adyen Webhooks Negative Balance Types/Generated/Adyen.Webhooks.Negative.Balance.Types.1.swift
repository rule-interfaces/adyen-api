public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Negative.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeBalanceCompensationWarningNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationData
        public var environment: String
        public let type: Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationData, environment: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = .balancePlatformNegativeBalanceCompensationWarningScheduled
        }

        private init(
            data: Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationData,
            environment: String,
            type: Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balancePlatformNegativeBalanceCompensationWarningScheduled = "balancePlatform.negativeBalanceCompensationWarning.scheduled"
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAccountBalanceNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Balance.BalanceNotificationData
        public var environment: String
        public let type: Adyen.Webhooks.Balance.BalanceAccountBalanceNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: Adyen.Webhooks.Balance.BalanceNotificationData, environment: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = .balancePlatformBalanceAccountBalanceUpdated
        }

        private init(
            data: Adyen.Webhooks.Balance.BalanceNotificationData,
            environment: String,
            type: Adyen.Webhooks.Balance.BalanceAccountBalanceNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Balance.BalanceAccountBalanceNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Balance.BalanceAccountBalanceNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balancePlatformBalanceAccountBalanceUpdated = "balancePlatform.balanceAccount.balance.updated"
    }
}

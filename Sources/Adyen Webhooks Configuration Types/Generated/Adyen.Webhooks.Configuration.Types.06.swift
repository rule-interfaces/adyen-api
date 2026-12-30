public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutScheduleBANotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.AccountPayoutConfigWebhookData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.PayoutScheduleBANotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.AccountPayoutConfigWebhookData,
            environment: String,
            type: Adyen.Webhooks.Configuration.PayoutScheduleBANotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.PayoutScheduleBANotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.balanceAccountPayoutSchedule.created": .balancePlatformBalanceAccountPayoutScheduleCreated
            case "balancePlatform.balanceAccountPayoutSchedule.updated": .balancePlatformBalanceAccountPayoutScheduleUpdated
            case "balancePlatform.balanceAccountPayoutSchedule.deleted": .balancePlatformBalanceAccountPayoutScheduleDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformBalanceAccountPayoutScheduleCreated: "balancePlatform.balanceAccountPayoutSchedule.created"
        case .balancePlatformBalanceAccountPayoutScheduleUpdated: "balancePlatform.balanceAccountPayoutSchedule.updated"
        case .balancePlatformBalanceAccountPayoutScheduleDeleted: "balancePlatform.balanceAccountPayoutSchedule.deleted"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.PayoutScheduleBANotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformBalanceAccountPayoutScheduleCreated
        case balancePlatformBalanceAccountPayoutScheduleUpdated
        case balancePlatformBalanceAccountPayoutScheduleDeleted
        case other(String)
    }
}

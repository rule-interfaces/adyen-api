public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutScheduleBPNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.PlatformPayoutConfigWebhookData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.PayoutScheduleBPNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.PlatformPayoutConfigWebhookData,
            environment: String,
            type: Adyen.Webhooks.Configuration.PayoutScheduleBPNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.PayoutScheduleBPNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.balancePlatformPayoutSchedule.created": .balancePlatformBalancePlatformPayoutScheduleCreated
            case "balancePlatform.balancePlatformPayoutSchedule.updated": .balancePlatformBalancePlatformPayoutScheduleUpdated
            case "balancePlatform.balancePlatformPayoutSchedule.deleted": .balancePlatformBalancePlatformPayoutScheduleDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformBalancePlatformPayoutScheduleCreated: "balancePlatform.balancePlatformPayoutSchedule.created"
        case .balancePlatformBalancePlatformPayoutScheduleUpdated: "balancePlatform.balancePlatformPayoutSchedule.updated"
        case .balancePlatformBalancePlatformPayoutScheduleDeleted: "balancePlatform.balancePlatformPayoutSchedule.deleted"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.PayoutScheduleBPNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformBalancePlatformPayoutScheduleCreated
        case balancePlatformBalancePlatformPayoutScheduleUpdated
        case balancePlatformBalancePlatformPayoutScheduleDeleted
        case other(String)
    }
}

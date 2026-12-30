public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SweepConfigurationNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.SweepConfigurationNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.SweepConfigurationNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.SweepConfigurationNotificationData,
            environment: String,
            type: Adyen.Webhooks.Configuration.SweepConfigurationNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.SweepConfigurationNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.balanceAccountSweep.created": .balancePlatformBalanceAccountSweepCreated
            case "balancePlatform.balanceAccountSweep.updated": .balancePlatformBalanceAccountSweepUpdated
            case "balancePlatform.balanceAccountSweep.deleted": .balancePlatformBalanceAccountSweepDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformBalanceAccountSweepCreated: "balancePlatform.balanceAccountSweep.created"
        case .balancePlatformBalanceAccountSweepUpdated: "balancePlatform.balanceAccountSweep.updated"
        case .balancePlatformBalanceAccountSweepDeleted: "balancePlatform.balanceAccountSweep.deleted"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.SweepConfigurationNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformBalanceAccountSweepCreated
        case balancePlatformBalanceAccountSweepUpdated
        case balancePlatformBalanceAccountSweepDeleted
        case other(String)
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAccountNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.BalanceAccountNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.BalanceAccountNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.BalanceAccountNotificationData,
            environment: String,
            type: Adyen.Webhooks.Configuration.BalanceAccountNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.BalanceAccountNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.balanceAccount.updated": .balancePlatformBalanceAccountUpdated
            case "balancePlatform.balanceAccount.created": .balancePlatformBalanceAccountCreated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformBalanceAccountUpdated: "balancePlatform.balanceAccount.updated"
        case .balancePlatformBalanceAccountCreated: "balancePlatform.balanceAccount.created"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.BalanceAccountNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformBalanceAccountUpdated
        case balancePlatformBalanceAccountCreated
        case other(String)
    }
}

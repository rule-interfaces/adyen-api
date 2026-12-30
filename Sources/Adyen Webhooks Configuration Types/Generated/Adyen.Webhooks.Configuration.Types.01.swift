public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.AccountHolderNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.AccountHolderNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.AccountHolderNotificationData,
            environment: String,
            type: Adyen.Webhooks.Configuration.AccountHolderNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.AccountHolderNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.accountHolder.updated": .balancePlatformAccountHolderUpdated
            case "balancePlatform.accountHolder.created": .balancePlatformAccountHolderCreated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformAccountHolderUpdated: "balancePlatform.accountHolder.updated"
        case .balancePlatformAccountHolderCreated: "balancePlatform.accountHolder.created"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.AccountHolderNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformAccountHolderUpdated
        case balancePlatformAccountHolderCreated
        case other(String)
    }
}

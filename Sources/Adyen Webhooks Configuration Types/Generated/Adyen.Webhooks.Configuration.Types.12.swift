public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardOrderNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.CardOrderItem
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.CardOrderNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.CardOrderItem,
            environment: String,
            type: Adyen.Webhooks.Configuration.CardOrderNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.CardOrderNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.cardorder.created": .balancePlatformCardorderCreated
            case "balancePlatform.cardorder.updated": .balancePlatformCardorderUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformCardorderCreated: "balancePlatform.cardorder.created"
        case .balancePlatformCardorderUpdated: "balancePlatform.cardorder.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.CardOrderNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformCardorderCreated
        case balancePlatformCardorderUpdated
        case other(String)
    }
}

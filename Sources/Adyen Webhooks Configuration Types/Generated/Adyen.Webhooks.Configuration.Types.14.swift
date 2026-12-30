public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTokenNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.NetworkTokenNotificationDataV2
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.NetworkTokenNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.NetworkTokenNotificationDataV2,
            environment: String,
            type: Adyen.Webhooks.Configuration.NetworkTokenNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.NetworkTokenNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.networkToken.created": .balancePlatformNetworkTokenCreated
            case "balancePlatform.networkToken.updated": .balancePlatformNetworkTokenUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformNetworkTokenCreated: "balancePlatform.networkToken.created"
        case .balancePlatformNetworkTokenUpdated: "balancePlatform.networkToken.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.NetworkTokenNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformNetworkTokenCreated
        case balancePlatformNetworkTokenUpdated
        case other(String)
    }
}

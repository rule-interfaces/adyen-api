public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.MandateNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.MandateNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.MandateNotificationData,
            environment: String,
            type: Adyen.Webhooks.Configuration.MandateNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.MandateNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.mandate.created": .balancePlatformMandateCreated
            case "balancePlatform.mandate.updated": .balancePlatformMandateUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformMandateCreated: "balancePlatform.mandate.created"
        case .balancePlatformMandateUpdated: "balancePlatform.mandate.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.MandateNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformMandateCreated
        case balancePlatformMandateUpdated
        case other(String)
    }
}

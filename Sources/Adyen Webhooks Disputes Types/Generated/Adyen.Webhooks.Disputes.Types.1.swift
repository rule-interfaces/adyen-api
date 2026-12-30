public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Disputes.DisputeEventNotification
        public var type: Adyen.Webhooks.Disputes.DisputeNotificationRequest.TypeValue

        public init(data: Adyen.Webhooks.Disputes.DisputeEventNotification, type: Adyen.Webhooks.Disputes.DisputeNotificationRequest.TypeValue) {
            self.data = data
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Disputes.DisputeNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.dispute.created": .balancePlatformDisputeCreated
            case "balancePlatform.dispute.updated": .balancePlatformDisputeUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformDisputeCreated: "balancePlatform.dispute.created"
        case .balancePlatformDisputeUpdated: "balancePlatform.dispute.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Disputes.DisputeNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformDisputeCreated
        case balancePlatformDisputeUpdated
        case other(String)
    }
}

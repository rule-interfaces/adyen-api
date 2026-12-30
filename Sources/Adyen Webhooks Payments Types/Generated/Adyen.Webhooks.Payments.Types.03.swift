public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutgoingTransferNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Payments.OutgoingTransferNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Payments.OutgoingTransferNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            data: Adyen.Webhooks.Payments.OutgoingTransferNotificationData,
            environment: String,
            type: Adyen.Webhooks.Payments.OutgoingTransferNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Payments.OutgoingTransferNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.outgoingTransfer.created": .balancePlatformOutgoingTransferCreated
            case "balancePlatform.outgoingTransfer.updated": .balancePlatformOutgoingTransferUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformOutgoingTransferCreated: "balancePlatform.outgoingTransfer.created"
        case .balancePlatformOutgoingTransferUpdated: "balancePlatform.outgoingTransfer.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Payments.OutgoingTransferNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformOutgoingTransferCreated
        case balancePlatformOutgoingTransferUpdated
        case other(String)
    }
}

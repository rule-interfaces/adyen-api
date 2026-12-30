public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingTransferNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Payments.IncomingTransferNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Payments.IncomingTransferNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            data: Adyen.Webhooks.Payments.IncomingTransferNotificationData,
            environment: String,
            type: Adyen.Webhooks.Payments.IncomingTransferNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Payments.IncomingTransferNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.incomingTransfer.updated": .balancePlatformIncomingTransferUpdated
            case "balancePlatform.incomingTransfer.created": .balancePlatformIncomingTransferCreated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformIncomingTransferUpdated: "balancePlatform.incomingTransfer.updated"
        case .balancePlatformIncomingTransferCreated: "balancePlatform.incomingTransfer.created"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Payments.IncomingTransferNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformIncomingTransferUpdated
        case balancePlatformIncomingTransferCreated
        case other(String)
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Transfers.TransferData
        public var environment: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Adyen.Webhooks.Transfers.TransferNotificationRequest.TypeValue?

        @inline(never)
        public init(
            data: Adyen.Webhooks.Transfers.TransferData,
            environment: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: Adyen.Webhooks.Transfers.TransferNotificationRequest.TypeValue? = nil
        ) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.transfer.created": .balancePlatformTransferCreated
            case "balancePlatform.transfer.updated": .balancePlatformTransferUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformTransferCreated: "balancePlatform.transfer.created"
        case .balancePlatformTransferUpdated: "balancePlatform.transfer.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformTransferCreated
        case balancePlatformTransferUpdated
        case other(String)
    }
}

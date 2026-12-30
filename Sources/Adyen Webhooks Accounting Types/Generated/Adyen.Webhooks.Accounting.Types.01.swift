public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Accounting.TransferNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Accounting.TransferNotificationRequest.TypeValue?

        @inline(never)
        public init(data: Adyen.Webhooks.Accounting.TransferNotificationData, environment: String, type: Adyen.Webhooks.Accounting.TransferNotificationRequest.TypeValue? = nil) {
            self.data = data
            self.environment = environment
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationRequest.TypeValue {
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

extension Adyen.Webhooks.Accounting.TransferNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformTransferCreated
        case balancePlatformTransferUpdated
        case other(String)
    }
}

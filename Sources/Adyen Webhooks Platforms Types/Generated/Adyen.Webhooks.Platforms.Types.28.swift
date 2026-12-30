import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderStoreStatusChangeNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("newStatus")
        public var newStatus: Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent.NewStatus
        @Named("oldStatus")
        public var oldStatus: Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent.OldStatus
        public var store: String
        @Named("storeReference")
        public var storeReference: String
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        public var reason: String?

        public init(
            accountHolderCode: String,
            newStatus: Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent.NewStatus,
            oldStatus: Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent.OldStatus,
            store: String,
            storeReference: String,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            reason: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.newStatus = newStatus
            self.oldStatus = oldStatus
            self.store = store
            self.storeReference = storeReference
            self.invalidFields = invalidFields
            self.reason = reason
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent.NewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Closed": .closed
            case "Inactive": .inactive
            case "InactiveWithModifications": .inactiveWithModifications
            case "Pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .closed: "Closed"
        case .inactive: "Inactive"
        case .inactiveWithModifications: "InactiveWithModifications"
        case .pending: "Pending"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent.OldStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Closed": .closed
            case "Inactive": .inactive
            case "InactiveWithModifications": .inactiveWithModifications
            case "Pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .closed: "Closed"
        case .inactive: "Inactive"
        case .inactiveWithModifications: "InactiveWithModifications"
        case .pending: "Pending"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent {
    public enum NewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case inactiveWithModifications
        case pending
        case other(String)
    }
}

extension Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotificationContent {
    public enum OldStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case inactiveWithModifications
        case pending
        case other(String)
    }
}

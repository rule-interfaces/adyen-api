import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderStatus: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Platforms.Account.AccountHolderStatus.Status
        public var events: [Adyen.Platforms.Account.AccountEvent]?
        @Named("payoutState")
        public var payoutState: Adyen.Platforms.Account.AccountPayoutState?
        @Named("processingState")
        public var processingState: Adyen.Platforms.Account.AccountProcessingState?
        @Named("statusReason")
        public var statusReason: String?

        public init(
            status: Adyen.Platforms.Account.AccountHolderStatus.Status,
            events: [Adyen.Platforms.Account.AccountEvent]? = nil,
            payoutState: Adyen.Platforms.Account.AccountPayoutState? = nil,
            processingState: Adyen.Platforms.Account.AccountProcessingState? = nil,
            statusReason: String? = nil
        ) {
            self.status = status
            self.events = events
            self.payoutState = payoutState
            self.processingState = processingState
            self.statusReason = statusReason
        }
    }
}

extension Adyen.Platforms.Account.AccountHolderStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Closed": .closed
            case "Inactive": .inactive
            case "Suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .closed: "Closed"
        case .inactive: "Inactive"
        case .suspended: "Suspended"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Account.AccountHolderStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}

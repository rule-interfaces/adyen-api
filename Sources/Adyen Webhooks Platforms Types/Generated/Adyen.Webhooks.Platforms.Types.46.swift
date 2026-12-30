import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderStatus: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Webhooks.Platforms.AccountHolderStatus.Status
        public var events: [Adyen.Webhooks.Platforms.AccountEvent]?
        @Named("payoutState")
        public var payoutState: Adyen.Webhooks.Platforms.AccountPayoutState?
        @Named("processingState")
        public var processingState: Adyen.Webhooks.Platforms.AccountProcessingState?
        @Named("statusReason")
        public var statusReason: String?

        public init(
            status: Adyen.Webhooks.Platforms.AccountHolderStatus.Status,
            events: [Adyen.Webhooks.Platforms.AccountEvent]? = nil,
            payoutState: Adyen.Webhooks.Platforms.AccountPayoutState? = nil,
            processingState: Adyen.Webhooks.Platforms.AccountProcessingState? = nil,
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

extension Adyen.Webhooks.Platforms.AccountHolderStatus.Status {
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

extension Adyen.Webhooks.Platforms.AccountHolderStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}

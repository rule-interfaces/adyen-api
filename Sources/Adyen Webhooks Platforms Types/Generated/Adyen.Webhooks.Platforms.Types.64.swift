public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountEvent: Hashable, Sendable, JSON.Coded {
        public var event: Adyen.Webhooks.Platforms.AccountEvent.Event?
        @Named("executionDate")
        public var executionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reason: String?

        public init(event: Adyen.Webhooks.Platforms.AccountEvent.Event? = nil, executionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, reason: String? = nil) {
            self.event = event
            self.executionDate = executionDate
            self.reason = reason
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountEvent.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InactivateAccount": .inactivateAccount
            case "RefundNotPaidOutTransfers": .refundNotPaidOutTransfers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactivateAccount: "InactivateAccount"
        case .refundNotPaidOutTransfers: "RefundNotPaidOutTransfers"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountEvent {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactivateAccount
        case refundNotPaidOutTransfers
        case other(String)
    }
}

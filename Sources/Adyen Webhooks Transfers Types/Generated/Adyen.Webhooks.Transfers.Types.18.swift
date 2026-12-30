import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferReview: Hashable, Sendable, JSON.Coded {
        @Named("numberOfApprovalsRequired")
        public var numberOfApprovalsRequired: Int32?
        @Named("scaOnApproval")
        public var scaOnApproval: Adyen.Webhooks.Transfers.TransferReview.ScaOnApproval?

        public init(numberOfApprovalsRequired: Int32? = nil, scaOnApproval: Adyen.Webhooks.Transfers.TransferReview.ScaOnApproval? = nil) {
            self.numberOfApprovalsRequired = numberOfApprovalsRequired
            self.scaOnApproval = scaOnApproval
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferReview.ScaOnApproval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "notApplicable": .notApplicable
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .notApplicable: "notApplicable"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferReview {
    public enum ScaOnApproval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case notApplicable
        case required
        case other(String)
    }
}

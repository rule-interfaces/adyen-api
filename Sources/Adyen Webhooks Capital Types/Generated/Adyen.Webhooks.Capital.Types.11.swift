public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var code: Adyen.Webhooks.Capital.Status.Code
        public var actions: [Adyen.Webhooks.Capital.Action]?

        public init(code: Adyen.Webhooks.Capital.Status.Code, actions: [Adyen.Webhooks.Capital.Action]? = nil) {
            self.code = code
            self.actions = actions
        }
    }
}

extension Adyen.Webhooks.Capital.Status.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Active": .active
            case "Repaid": .repaid
            case "WrittenOff": .writtenOff
            case "Failed": .failed
            case "Revoked": .revoked
            case "Requested": .requested
            case "Reviewing": .reviewing
            case "Approved": .approved
            case "Rejected": .rejected
            case "Cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .active: "Active"
        case .repaid: "Repaid"
        case .writtenOff: "WrittenOff"
        case .failed: "Failed"
        case .revoked: "Revoked"
        case .requested: "Requested"
        case .reviewing: "Reviewing"
        case .approved: "Approved"
        case .rejected: "Rejected"
        case .cancelled: "Cancelled"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Capital.Status {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case repaid
        case writtenOff
        case failed
        case revoked
        case requested
        case reviewing
        case approved
        case rejected
        case cancelled
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Data.Protection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubjectErasureResponse: Hashable, Sendable, JSON.Coded {
        public var result: Adyen.Data.Protection.SubjectErasureResponse.Result?

        public init(result: Adyen.Data.Protection.SubjectErasureResponse.Result? = nil) {
            self.result = result
        }
    }
}

extension Adyen.Data.Protection.SubjectErasureResponse.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE_RECURRING_TOKEN_EXISTS": .activeRecurringTokenExists
            case "ALREADY_PROCESSED": .alreadyProcessed
            case "PAYMENT_NOT_FOUND": .paymentNotFound
            case "SUCCESS": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activeRecurringTokenExists: "ACTIVE_RECURRING_TOKEN_EXISTS"
        case .alreadyProcessed: "ALREADY_PROCESSED"
        case .paymentNotFound: "PAYMENT_NOT_FOUND"
        case .success: "SUCCESS"
        case .other(let value): value
        }
    }
}

extension Adyen.Data.Protection.SubjectErasureResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activeRecurringTokenExists
        case alreadyProcessed
        case paymentNotFound
        case success
        case other(String)
    }
}

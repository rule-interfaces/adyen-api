import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationErrorRecursive: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var type: Adyen.Webhooks.Management.VerificationErrorRecursive.TypeValue?
        @Named("remediatingActions")
        public var remediatingActions: [Adyen.Webhooks.Management.RemediatingAction]?

        public init(
            code: String? = nil,
            message: String? = nil,
            type: Adyen.Webhooks.Management.VerificationErrorRecursive.TypeValue? = nil,
            remediatingActions: [Adyen.Webhooks.Management.RemediatingAction]? = nil
        ) {
            self.code = code
            self.message = message
            self.type = type
            self.remediatingActions = remediatingActions
        }
    }
}

extension Adyen.Webhooks.Management.VerificationErrorRecursive.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dataMissing": .dataMissing
            case "dataReview": .dataReview
            case "invalidInput": .invalidInput
            case "pendingStatus": .pendingStatus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataMissing: "dataMissing"
        case .dataReview: "dataReview"
        case .invalidInput: "invalidInput"
        case .pendingStatus: "pendingStatus"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Management.VerificationErrorRecursive {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataMissing
        case dataReview
        case invalidInput
        case pendingStatus
        case other(String)
    }
}

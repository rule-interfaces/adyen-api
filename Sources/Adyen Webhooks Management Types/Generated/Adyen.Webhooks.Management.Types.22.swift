import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationError: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        @Named("remediatingActions")
        public var remediatingActions: [Adyen.Webhooks.Management.RemediatingAction]?
        @Named("subErrors")
        public var subErrors: [Adyen.Webhooks.Management.VerificationErrorRecursive]?
        public var type: Adyen.Webhooks.Management.VerificationError.TypeValue?

        public init(
            code: String? = nil,
            message: String? = nil,
            remediatingActions: [Adyen.Webhooks.Management.RemediatingAction]? = nil,
            subErrors: [Adyen.Webhooks.Management.VerificationErrorRecursive]? = nil,
            type: Adyen.Webhooks.Management.VerificationError.TypeValue? = nil
        ) {
            self.code = code
            self.message = message
            self.remediatingActions = remediatingActions
            self.subErrors = subErrors
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Management.VerificationError.TypeValue {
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

extension Adyen.Webhooks.Management.VerificationError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataMissing
        case dataReview
        case invalidInput
        case pendingStatus
        case other(String)
    }
}

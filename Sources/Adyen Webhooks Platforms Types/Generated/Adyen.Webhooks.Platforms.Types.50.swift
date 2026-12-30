import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCCheckStatusData: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Webhooks.Platforms.KYCCheckStatusData.Status
        public var type: Adyen.Webhooks.Platforms.KYCCheckStatusData.TypeValue
        @Named("requiredFields")
        public var requiredFields: [String]?
        public var summary: Adyen.Webhooks.Platforms.KYCCheckSummary?

        public init(
            status: Adyen.Webhooks.Platforms.KYCCheckStatusData.Status,
            type: Adyen.Webhooks.Platforms.KYCCheckStatusData.TypeValue,
            requiredFields: [String]? = nil,
            summary: Adyen.Webhooks.Platforms.KYCCheckSummary? = nil
        ) {
            self.status = status
            self.type = type
            self.requiredFields = requiredFields
            self.summary = summary
        }
    }
}

extension Adyen.Webhooks.Platforms.KYCCheckStatusData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWAITING_DATA": .awaitingData
            case "DATA_PROVIDED": .dataProvided
            case "FAILED": .failed
            case "INVALID_DATA": .invalidData
            case "PASSED": .passed
            case "PENDING": .pending
            case "PENDING_REVIEW": .pendingReview
            case "RETRY_LIMIT_REACHED": .retryLimitReached
            case "UNCHECKED": .unchecked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingData: "AWAITING_DATA"
        case .dataProvided: "DATA_PROVIDED"
        case .failed: "FAILED"
        case .invalidData: "INVALID_DATA"
        case .passed: "PASSED"
        case .pending: "PENDING"
        case .pendingReview: "PENDING_REVIEW"
        case .retryLimitReached: "RETRY_LIMIT_REACHED"
        case .unchecked: "UNCHECKED"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.KYCCheckStatusData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK_ACCOUNT_VERIFICATION": .bankAccountVerification
            case "CARD_VERIFICATION": .cardVerification
            case "COMPANY_VERIFICATION": .companyVerification
            case "IDENTITY_VERIFICATION": .identityVerification
            case "LEGAL_ARRANGEMENT_VERIFICATION": .legalArrangementVerification
            case "NONPROFIT_VERIFICATION": .nonprofitVerification
            case "PASSPORT_VERIFICATION": .passportVerification
            case "PAYOUT_METHOD_VERIFICATION": .payoutMethodVerification
            case "PCI_VERIFICATION": .pciVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccountVerification: "BANK_ACCOUNT_VERIFICATION"
        case .cardVerification: "CARD_VERIFICATION"
        case .companyVerification: "COMPANY_VERIFICATION"
        case .identityVerification: "IDENTITY_VERIFICATION"
        case .legalArrangementVerification: "LEGAL_ARRANGEMENT_VERIFICATION"
        case .nonprofitVerification: "NONPROFIT_VERIFICATION"
        case .passportVerification: "PASSPORT_VERIFICATION"
        case .payoutMethodVerification: "PAYOUT_METHOD_VERIFICATION"
        case .pciVerification: "PCI_VERIFICATION"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.KYCCheckStatusData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingData
        case dataProvided
        case failed
        case invalidData
        case passed
        case pending
        case pendingReview
        case retryLimitReached
        case unchecked
        case other(String)
    }
}

extension Adyen.Webhooks.Platforms.KYCCheckStatusData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccountVerification
        case cardVerification
        case companyVerification
        case identityVerification
        case legalArrangementVerification
        case nonprofitVerification
        case passportVerification
        case payoutMethodVerification
        case pciVerification
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptTermsOfServiceResponse: Hashable, Sendable, JSON.Coded {
        @Named("acceptedBy")
        public var acceptedBy: String?
        public var id: String?
        @Named("ipAddress")
        public var ipAddress: String?
        public var language: String?
        @Named("termsOfServiceDocumentId")
        public var termsOfServiceDocumentId: String?
        public var type: Adyen.Legal.Entity.AcceptTermsOfServiceResponse.TypeValue?

        public init(
            acceptedBy: String? = nil,
            id: String? = nil,
            ipAddress: String? = nil,
            language: String? = nil,
            termsOfServiceDocumentId: String? = nil,
            type: Adyen.Legal.Entity.AcceptTermsOfServiceResponse.TypeValue? = nil
        ) {
            self.acceptedBy = acceptedBy
            self.id = id
            self.ipAddress = ipAddress
            self.language = language
            self.termsOfServiceDocumentId = termsOfServiceDocumentId
            self.type = type
        }
    }
}

extension Adyen.Legal.Entity.AcceptTermsOfServiceResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adyenAccount": .adyenAccount
            case "adyenCapital": .adyenCapital
            case "adyenCapitalCashAdvance": .adyenCapitalCashAdvance
            case "adyenCard": .adyenCard
            case "adyenChargeCard": .adyenChargeCard
            case "adyenForPlatformsAdvanced": .adyenForPlatformsAdvanced
            case "adyenForPlatformsManage": .adyenForPlatformsManage
            case "adyenFranchisee": .adyenFranchisee
            case "adyenIssuing": .adyenIssuing
            case "adyenPccr": .adyenPccr
            case "directDebit": .directDebit
            case "kycOnInvite": .kycOnInvite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adyenAccount: "adyenAccount"
        case .adyenCapital: "adyenCapital"
        case .adyenCapitalCashAdvance: "adyenCapitalCashAdvance"
        case .adyenCard: "adyenCard"
        case .adyenChargeCard: "adyenChargeCard"
        case .adyenForPlatformsAdvanced: "adyenForPlatformsAdvanced"
        case .adyenForPlatformsManage: "adyenForPlatformsManage"
        case .adyenFranchisee: "adyenFranchisee"
        case .adyenIssuing: "adyenIssuing"
        case .adyenPccr: "adyenPccr"
        case .directDebit: "directDebit"
        case .kycOnInvite: "kycOnInvite"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.AcceptTermsOfServiceResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adyenAccount
        case adyenCapital
        case adyenCapitalCashAdvance
        case adyenCard
        case adyenChargeCard
        case adyenForPlatformsAdvanced
        case adyenForPlatformsManage
        case adyenFranchisee
        case adyenIssuing
        case adyenPccr
        case directDebit
        case kycOnInvite
        case other(String)
    }
}

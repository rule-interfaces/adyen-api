import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTermsOfServiceDocumentResponse: Hashable, Sendable, JSON.Coded {
        public var document: IETF.RFC.`4648`.Base64.Bytes?
        public var id: String?
        public var language: String?
        @Named("termsOfServiceDocumentFormat")
        public var termsOfServiceDocumentFormat: String?
        @Named("termsOfServiceDocumentId")
        public var termsOfServiceDocumentId: String?
        public var type: Adyen.Legal.Entity.GetTermsOfServiceDocumentResponse.TypeValue?

        public init(
            document: IETF.RFC.`4648`.Base64.Bytes? = nil,
            id: String? = nil,
            language: String? = nil,
            termsOfServiceDocumentFormat: String? = nil,
            termsOfServiceDocumentId: String? = nil,
            type: Adyen.Legal.Entity.GetTermsOfServiceDocumentResponse.TypeValue? = nil
        ) {
            self.document = document
            self.id = id
            self.language = language
            self.termsOfServiceDocumentFormat = termsOfServiceDocumentFormat
            self.termsOfServiceDocumentId = termsOfServiceDocumentId
            self.type = type
        }
    }
}

extension Adyen.Legal.Entity.GetTermsOfServiceDocumentResponse.TypeValue {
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

extension Adyen.Legal.Entity.GetTermsOfServiceDocumentResponse {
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

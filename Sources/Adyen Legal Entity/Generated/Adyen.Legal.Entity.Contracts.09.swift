public import Adyen_Legal_Entity_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenLegalEntityContracts.API.LegalEntities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TermsOfService: TermsOfService.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetTermsOfServiceDocumentResponse
            func update(
                id: String,
                termsofservicedocumentid: String,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Update
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.AcceptTermsOfServiceResponse
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "termsOfService"
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "lem/v4/legalEntities"
        \.id
        "termsOfService"
        \.termsofservicedocumentid
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Update.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService {
    public enum Request {}
}

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var type: AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create.TypeValue
        @Named("termsOfServiceDocumentFormat")
        public var termsOfServiceDocumentFormat: String?

        public init(language: String, type: AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create.TypeValue, termsOfServiceDocumentFormat: String? = nil) {
            self.language = language
            self.type = type
            self.termsOfServiceDocumentFormat = termsOfServiceDocumentFormat
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("acceptedBy")
        public var acceptedBy: String
        @Named("ipAddress")
        public var ipAddress: String?

        public init(acceptedBy: String, ipAddress: String? = nil) {
            self.acceptedBy = acceptedBy
            self.ipAddress = ipAddress
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create.TypeValue {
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

extension AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create {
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

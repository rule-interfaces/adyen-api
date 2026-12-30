public import Adyen_Legal_Entity_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SigningRequired: SigningRequired.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.CalculatePciStatusResponse
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "pciQuestionnaires/signingRequired"
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired {
    public enum Request {}
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("additionalSalesChannels")
        public var additionalSalesChannels: [AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create.AdditionalSalesChannels]?

        public init(additionalSalesChannels: [AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create.AdditionalSalesChannels]? = nil) {
            self.additionalSalesChannels = additionalSalesChannels
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create.AdditionalSalesChannels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eCommerce": .eCommerce
            case "ecomMoto": .ecomMoto
            case "pos": .pos
            case "posMoto": .posMoto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eCommerce: "eCommerce"
        case .ecomMoto: "ecomMoto"
        case .pos: "pos"
        case .posMoto: "posMoto"
        case .other(let value): value
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create {
    public enum AdditionalSalesChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eCommerce
        case ecomMoto
        case pos
        case posMoto
        case other(String)
    }
}

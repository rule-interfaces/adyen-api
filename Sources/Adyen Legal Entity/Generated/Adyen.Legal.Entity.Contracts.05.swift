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
    public struct GeneratePciTemplates: GeneratePciTemplates.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                id: String,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GeneratePciDescriptionResponse
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "pciQuestionnaires/generatePciTemplates"
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates {
    public enum RequestValues {}
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("additionalSalesChannels")
        public var additionalSalesChannels: [AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction.AdditionalSalesChannels]?
        public var language: String?

        public init(
            additionalSalesChannels: [AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction.AdditionalSalesChannels]? = nil,
            language: String? = nil
        ) {
            self.additionalSalesChannels = additionalSalesChannels
            self.language = language
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction.AdditionalSalesChannels {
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

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction {
    public enum AdditionalSalesChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eCommerce
        case ecomMoto
        case pos
        case posMoto
        case other(String)
    }
}

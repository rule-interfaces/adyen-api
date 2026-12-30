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
    public struct SignPciTemplates: SignPciTemplates.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                id: String,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates.RequestValues.CallAsFunction
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.PciSigningResponse
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "pciQuestionnaires/signPciTemplates"
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates.RequestValues.CallAsFunction.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates {
    public enum RequestValues {}
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("pciTemplateReferences")
        public var pciTemplateReferences: [String]
        @Named("signedBy")
        public var signedBy: String

        public init(pciTemplateReferences: [String], signedBy: String) {
            self.pciTemplateReferences = pciTemplateReferences
            self.signedBy = signedBy
        }
    }
}

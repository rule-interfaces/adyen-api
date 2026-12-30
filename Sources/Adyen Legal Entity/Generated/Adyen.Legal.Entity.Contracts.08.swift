public import Adyen_Legal_Entity_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenLegalEntityContracts.API.LegalEntities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PciQuestionnaires: PciQuestionnaires.Interface, Sendable {
        public protocol Interface {
            var generatePciTemplates: AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates { get }
            var signPciTemplates: AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates { get }
            var signingRequired: AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired { get }
            func list(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetPciQuestionnaireInfosResponse
            func get(id: String, pciid: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetPciQuestionnaireResponse
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/legalEntities"
        \.id
        "pciQuestionnaires"
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/legalEntities"
        \.id
        "pciQuestionnaires"
        \.pciid
    }
}

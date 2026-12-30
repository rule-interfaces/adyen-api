public import Adyen_Legal_Entity_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenLegalEntityContracts.API.LegalEntities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BusinessLines: BusinessLines.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLines
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.BusinessLines: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.BusinessLines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/legalEntities"
        \.id
        "businessLines"
    }
}

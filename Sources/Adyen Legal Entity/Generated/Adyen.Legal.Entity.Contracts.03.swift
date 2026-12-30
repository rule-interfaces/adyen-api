public import Adyen_Legal_Entity_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenLegalEntityContracts.API.LegalEntities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AcceptedTermsOfServiceDocument: AcceptedTermsOfServiceDocument.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                termsofserviceacceptancereference: String,
                _ query: AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument.Request.GetQuery
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetAcceptedTermsOfServiceDocumentResponse
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/legalEntities"
        \.id
        "acceptedTermsOfServiceDocument"
        \.termsofserviceacceptancereference
        HTTP.Query.form(AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument.Request.GetQuery.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument {
    public enum Request {}
}

extension AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("termsOfServiceDocumentFormat")
        public var termsOfServiceDocumentFormat: String?

        public init(termsOfServiceDocumentFormat: String? = nil) {
            self.termsOfServiceDocumentFormat = termsOfServiceDocumentFormat
        }
    }
}

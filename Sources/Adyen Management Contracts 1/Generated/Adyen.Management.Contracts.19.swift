public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientCertificates: ClientCertificates.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.CertificateSearchResponse
            func create(
                companyId: String,
                _ request: AdyenManagementContracts1.Companies.ClientCertificates.Request.Create
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ClientCertificateWithChain
        }
    }
}

extension AdyenManagementContracts1.Companies.ClientCertificates: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.ClientCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "clientCertificates"
    }
}

extension AdyenManagementContracts1.Companies.ClientCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "clientCertificates"
        HTTP.Body.json(AdyenManagementContracts1.Companies.ClientCertificates.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.ClientCertificates {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.ClientCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiCredential")
        public var apiCredential: String
        @Named("certificateSigningRequest")
        public var certificateSigningRequest: String

        public init(apiCredential: String, certificateSigningRequest: String) {
            self.apiCredential = apiCredential
            self.certificateSigningRequest = certificateSigningRequest
        }
    }
}

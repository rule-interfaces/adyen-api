public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts1.Companies.ApiCredentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AllowedOrigins: AllowedOrigins.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String, apiCredentialId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOriginsResponse
            func create(
                companyId: String,
                apiCredentialId: String,
                _ request: AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Request.Create
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin
            func get(companyId: String, apiCredentialId: String, originId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin
            func delete(companyId: String, apiCredentialId: String, originId: String) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
        "allowedOrigins"
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
        "allowedOrigins"
        HTTP.Body.json(AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
        "allowedOrigins"
        \.originId
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
        "allowedOrigins"
        \.originId
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        @Named("_links")
        public var links: Adyen.Management.Links?
        public var id: String?

        public init(domain: String, links: Adyen.Management.Links? = nil, id: String? = nil) {
            self.domain = domain
            self.links = links
            self.id = id
        }
    }
}

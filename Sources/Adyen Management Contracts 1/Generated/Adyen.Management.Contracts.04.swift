public import Adyen_Management_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiCredentials: ApiCredentials.Interface, Sendable {
        public protocol Interface {
            var allowedOrigins: AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins { get }
            func list(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.ApiCredentials.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListCompanyApiCredentialsResponse
            func create(
                companyId: String,
                _ request: AdyenManagementContracts1.Companies.ApiCredentials.Request.Create
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateCompanyApiCredentialResponse
            func get(companyId: String, apiCredentialId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyApiCredential
            func update(
                companyId: String,
                apiCredentialId: String,
                _ request: AdyenManagementContracts1.Companies.ApiCredentials.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyApiCredential
            func generateApiKey(companyId: String, apiCredentialId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateApiKeyResponse
            func generateClientKey(companyId: String, apiCredentialId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateClientKeyResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.ApiCredentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "apiCredentials"
        HTTP.Query.form(AdyenManagementContracts1.Companies.ApiCredentials.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "apiCredentials"
        HTTP.Body.json(AdyenManagementContracts1.Companies.ApiCredentials.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
        HTTP.Body.json(AdyenManagementContracts1.Companies.ApiCredentials.Request.Update.self)
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.GenerateApiKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
        "generateApiKey"
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.GenerateClientKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "apiCredentials"
        \.apiCredentialId
        "generateClientKey"
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.ApiCredentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(pageNumber: Int32? = nil, pageSize: Int32? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        @Named("associatedMerchantAccounts")
        public var associatedMerchantAccounts: [String]?
        public var description: String?
        public var roles: [String]?

        public init(allowedOrigins: [String]? = nil, associatedMerchantAccounts: [String]? = nil, description: String? = nil, roles: [String]? = nil) {
            self.allowedOrigins = allowedOrigins
            self.associatedMerchantAccounts = associatedMerchantAccounts
            self.description = description
            self.roles = roles
        }
    }
}

extension AdyenManagementContracts1.Companies.ApiCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        @Named("associatedMerchantAccounts")
        public var associatedMerchantAccounts: [String]?
        public var description: String?
        public var roles: [String]?
        @Named("subjectDN")
        public var subjectDn: String?

        public init(active: Bool? = nil, allowedOrigins: [String]? = nil, associatedMerchantAccounts: [String]? = nil, description: String? = nil, roles: [String]? = nil, subjectDn: String? = nil) {
            self.active = active
            self.allowedOrigins = allowedOrigins
            self.associatedMerchantAccounts = associatedMerchantAccounts
            self.description = description
            self.roles = roles
            self.subjectDn = subjectDn
        }
    }
}

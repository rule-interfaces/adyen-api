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

extension AdyenManagementContracts2.Merchants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiCredentials: ApiCredentials.Interface, Sendable {
        public protocol Interface {
            var allowedOrigins: AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins { get }
            func list(
                merchantId: String,
                _ query: AdyenManagementContracts2.Merchants.ApiCredentials.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantApiCredentialsResponse
            func create(
                merchantId: String,
                _ request: AdyenManagementContracts2.Merchants.ApiCredentials.Request.Create
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateApiCredentialResponse
            func get(merchantId: String, apiCredentialId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.ApiCredential
            func update(
                merchantId: String,
                apiCredentialId: String,
                _ request: AdyenManagementContracts2.Merchants.ApiCredentials.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ApiCredential
            func generateApiKey(merchantId: String, apiCredentialId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateApiKeyResponse
            func generateClientKey(merchantId: String, apiCredentialId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateClientKeyResponse
        }
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.ApiCredentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "apiCredentials"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.ApiCredentials.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "apiCredentials"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.ApiCredentials.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "apiCredentials"
        \.apiCredentialId
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "apiCredentials"
        \.apiCredentialId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.ApiCredentials.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials.GenerateApiKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "apiCredentials"
        \.apiCredentialId
        "generateApiKey"
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials.GenerateClientKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "apiCredentials"
        \.apiCredentialId
        "generateClientKey"
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.ApiCredentials.Request {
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

extension AdyenManagementContracts2.Merchants.ApiCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var description: String?
        public var roles: [String]?

        public init(allowedOrigins: [String]? = nil, description: String? = nil, roles: [String]? = nil) {
            self.allowedOrigins = allowedOrigins
            self.description = description
            self.roles = roles
        }
    }
}

extension AdyenManagementContracts2.Merchants.ApiCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var description: String?
        public var roles: [String]?
        @Named("subjectDN")
        public var subjectDn: String?

        public init(active: Bool? = nil, allowedOrigins: [String]? = nil, description: String? = nil, roles: [String]? = nil, subjectDn: String? = nil) {
            self.active = active
            self.allowedOrigins = allowedOrigins
            self.description = description
            self.roles = roles
            self.subjectDn = subjectDn
        }
    }
}

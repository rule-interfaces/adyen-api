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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(merchantId: String, _ query: AdyenManagementContracts2.Merchants.Users.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantUsersResponse
            func create(merchantId: String, _ request: AdyenManagementContracts2.Merchants.Users.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateUserResponse
            func get(merchantId: String, userId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.User
            func update(merchantId: String, userId: String, _ request: AdyenManagementContracts2.Merchants.Users.Request.Update) async throws(Adyen.Management.Failure) -> Adyen.Management.User
        }
    }
}

extension AdyenManagementContracts2.Merchants.Users: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "users"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.Users.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "users"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.Users.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "users"
        \.userId
    }
}

extension AdyenManagementContracts2.Merchants.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "users"
        \.userId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.Users.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.Users {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?
        public var username: String?

        public init(pageNumber: Int32? = nil, pageSize: Int32? = nil, username: String? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.username = username
        }
    }
}

extension AdyenManagementContracts2.Merchants.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: Adyen.Management.Name
        public var username: String
        @Named("accountGroups")
        public var accountGroups: [String]?
        @Named("loginMethod")
        public var loginMethod: String?
        public var roles: [String]?
        @Named("timeZoneCode")
        public var timeZoneCode: String?

        public init(email: String, name: Adyen.Management.Name, username: String, accountGroups: [String]? = nil, loginMethod: String? = nil, roles: [String]? = nil, timeZoneCode: String? = nil) {
            self.email = email
            self.name = name
            self.username = username
            self.accountGroups = accountGroups
            self.loginMethod = loginMethod
            self.roles = roles
            self.timeZoneCode = timeZoneCode
        }
    }
}

extension AdyenManagementContracts2.Merchants.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountGroups")
        public var accountGroups: [String]?
        public var active: Bool?
        public var email: String?
        @Named("loginMethod")
        public var loginMethod: String?
        public var name: Adyen.Management.Name2?
        public var roles: [String]?
        @Named("timeZoneCode")
        public var timeZoneCode: String?

        public init(
            accountGroups: [String]? = nil,
            active: Bool? = nil,
            email: String? = nil,
            loginMethod: String? = nil,
            name: Adyen.Management.Name2? = nil,
            roles: [String]? = nil,
            timeZoneCode: String? = nil
        ) {
            self.accountGroups = accountGroups
            self.active = active
            self.email = email
            self.loginMethod = loginMethod
            self.name = name
            self.roles = roles
            self.timeZoneCode = timeZoneCode
        }
    }
}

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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String, _ query: AdyenManagementContracts1.Companies.Users.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListCompanyUsersResponse
            func create(companyId: String, _ request: AdyenManagementContracts1.Companies.Users.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateCompanyUserResponse
            func get(companyId: String, userId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyUser
            func update(companyId: String, userId: String, _ request: AdyenManagementContracts1.Companies.Users.Request.Update) async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyUser
        }
    }
}

extension AdyenManagementContracts1.Companies.Users: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "users"
        HTTP.Query.form(AdyenManagementContracts1.Companies.Users.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "users"
        HTTP.Body.json(AdyenManagementContracts1.Companies.Users.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "users"
        \.userId
    }
}

extension AdyenManagementContracts1.Companies.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "users"
        \.userId
        HTTP.Body.json(AdyenManagementContracts1.Companies.Users.Request.Update.self)
    }
}

extension AdyenManagementContracts1.Companies.Users {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.Users.Request {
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

extension AdyenManagementContracts1.Companies.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: Adyen.Management.Name
        public var username: String
        @Named("accountAccess")
        public var accountAccess: Adyen.Management.AccountAccess?
        @Named("accountGroups")
        public var accountGroups: [String]?
        @Named("associatedMerchantAccounts")
        public var associatedMerchantAccounts: [String]?
        @Named("loginMethod")
        public var loginMethod: String?
        public var roles: [String]?
        @Named("timeZoneCode")
        public var timeZoneCode: String?

        public init(
            email: String,
            name: Adyen.Management.Name,
            username: String,
            accountAccess: Adyen.Management.AccountAccess? = nil,
            accountGroups: [String]? = nil,
            associatedMerchantAccounts: [String]? = nil,
            loginMethod: String? = nil,
            roles: [String]? = nil,
            timeZoneCode: String? = nil
        ) {
            self.email = email
            self.name = name
            self.username = username
            self.accountAccess = accountAccess
            self.accountGroups = accountGroups
            self.associatedMerchantAccounts = associatedMerchantAccounts
            self.loginMethod = loginMethod
            self.roles = roles
            self.timeZoneCode = timeZoneCode
        }
    }
}

extension AdyenManagementContracts1.Companies.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountAccess")
        public var accountAccess: Adyen.Management.AccountAccess?
        @Named("accountGroups")
        public var accountGroups: [String]?
        public var active: Bool?
        @Named("associatedMerchantAccounts")
        public var associatedMerchantAccounts: [String]?
        public var email: String?
        @Named("loginMethod")
        public var loginMethod: String?
        public var name: Adyen.Management.Name2?
        public var roles: [String]?
        @Named("timeZoneCode")
        public var timeZoneCode: String?

        public init(
            accountAccess: Adyen.Management.AccountAccess? = nil,
            accountGroups: [String]? = nil,
            active: Bool? = nil,
            associatedMerchantAccounts: [String]? = nil,
            email: String? = nil,
            loginMethod: String? = nil,
            name: Adyen.Management.Name2? = nil,
            roles: [String]? = nil,
            timeZoneCode: String? = nil
        ) {
            self.accountAccess = accountAccess
            self.accountGroups = accountGroups
            self.active = active
            self.associatedMerchantAccounts = associatedMerchantAccounts
            self.email = email
            self.loginMethod = loginMethod
            self.name = name
            self.roles = roles
            self.timeZoneCode = timeZoneCode
        }
    }
}

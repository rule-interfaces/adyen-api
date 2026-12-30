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

extension AdyenManagementContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Companies: Companies.Interface, Sendable {
        public protocol Interface {
            var androidApps: AdyenManagementContracts1.Companies.AndroidApps { get }
            var androidCertificates: AdyenManagementContracts1.Companies.AndroidCertificates { get }
            var apiCredentials: AdyenManagementContracts1.Companies.ApiCredentials { get }
            var billingEntities: AdyenManagementContracts1.Companies.BillingEntities { get }
            var merchants: AdyenManagementContracts1.Companies.Merchants { get }
            var shippingLocations: AdyenManagementContracts1.Companies.ShippingLocations { get }
            var terminalActions: AdyenManagementContracts1.Companies.TerminalActions { get }
            var terminalLogos: AdyenManagementContracts1.Companies.TerminalLogos { get }
            var terminalModels: AdyenManagementContracts1.Companies.TerminalModels { get }
            var terminalOrders: AdyenManagementContracts1.Companies.TerminalOrders { get }
            var terminalProducts: AdyenManagementContracts1.Companies.TerminalProducts { get }
            var terminalSettings: AdyenManagementContracts1.Companies.TerminalSettings { get }
            var users: AdyenManagementContracts1.Companies.Users { get }
            var webhooks: AdyenManagementContracts1.Companies.Webhooks { get }
            var campaignManagement: AdyenManagementContracts1.Companies.CampaignManagement { get }
            var clientCertificates: AdyenManagementContracts1.Companies.ClientCertificates { get }
            var terminalThemes: AdyenManagementContracts1.Companies.TerminalThemes { get }
            func list(_ query: AdyenManagementContracts1.Companies.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListCompanyResponse
            func get(companyId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Company
            func createNonprofit(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.Request.CreateNonprofitQuery,
                _ request: AdyenManagementContracts1.Companies.Request.CreateNonprofit
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListNonprofitsResponse
        }
    }
}

extension AdyenManagementContracts1.Companies: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        HTTP.Query.form(AdyenManagementContracts1.Companies.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
    }
}

extension AdyenManagementContracts1.Companies.CreateNonprofit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "nonprofits"
        HTTP.Query.form(AdyenManagementContracts1.Companies.Request.CreateNonprofitQuery.self)
        HTTP.Body.json(AdyenManagementContracts1.Companies.Request.CreateNonprofit.self)
    }
}

extension AdyenManagementContracts1.Companies {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.Request {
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

extension AdyenManagementContracts1.Companies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateNonprofitQuery: Hashable, Sendable, Form.Coded {
        @Named("searchTerm")
        public var searchTerm: String?
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?
        public var goal: String?

        public init(searchTerm: String? = nil, pageNumber: Int32? = nil, pageSize: Int32? = nil, goal: String? = nil) {
            self.searchTerm = searchTerm
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.goal = goal
        }
    }
}

extension AdyenManagementContracts1.Companies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNonprofit: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderIds")
        public var accountHolderIds: [String]

        public init(accountHolderIds: [String]) {
            self.accountHolderIds = accountHolderIds
        }
    }
}

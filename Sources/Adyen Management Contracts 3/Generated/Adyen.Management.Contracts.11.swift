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

extension AdyenManagementContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terminals: Terminals.Interface, Sendable {
        public protocol Interface {
            var scheduleActions: AdyenManagementContracts3.Terminals.ScheduleActions { get }
            var terminalLogos: AdyenManagementContracts3.Terminals.TerminalLogos { get }
            var terminalSettings: AdyenManagementContracts3.Terminals.TerminalSettings { get }
            var terminalThemes: AdyenManagementContracts3.Terminals.TerminalThemes { get }
            func list(_ query: AdyenManagementContracts3.Terminals.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListTerminalsResponse
            func reassign(terminalId: String, _ request: AdyenManagementContracts3.Terminals.Request.Reassign) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts3.Terminals: HTTP.Interface {}

extension AdyenManagementContracts3.Terminals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/terminals"
        HTTP.Query.form(AdyenManagementContracts3.Terminals.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts3.Terminals.Reassign: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/terminals"
        \.terminalId
        "reassign"
        HTTP.Body.json(AdyenManagementContracts3.Terminals.Request.Reassign.self)
    }
}

extension AdyenManagementContracts3.Terminals {
    public enum Request {}
}

extension AdyenManagementContracts3.Terminals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("searchQuery")
        public var searchQuery: String?
        @Named("otpQuery")
        public var otpQuery: String?
        public var countries: String?
        @Named("merchantIds")
        public var merchantIds: String?
        @Named("storeIds")
        public var storeIds: String?
        @Named("brandModels")
        public var brandModels: String?
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(
            searchQuery: String? = nil,
            otpQuery: String? = nil,
            countries: String? = nil,
            merchantIds: String? = nil,
            storeIds: String? = nil,
            brandModels: String? = nil,
            pageNumber: Int32? = nil,
            pageSize: Int32? = nil
        ) {
            self.searchQuery = searchQuery
            self.otpQuery = otpQuery
            self.countries = countries
            self.merchantIds = merchantIds
            self.storeIds = storeIds
            self.brandModels = brandModels
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension AdyenManagementContracts3.Terminals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reassign: Hashable, Sendable, JSON.Coded {
        @Named("companyId")
        public var companyId: String?
        public var inventory: Bool?
        @Named("merchantId")
        public var merchantId: String?
        @Named("storeId")
        public var storeId: String?

        public init(companyId: String? = nil, inventory: Bool? = nil, merchantId: String? = nil, storeId: String? = nil) {
            self.companyId = companyId
            self.inventory = inventory
            self.merchantId = merchantId
            self.storeId = storeId
        }
    }
}

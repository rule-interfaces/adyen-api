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

extension AdyenManagementContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merchants: Merchants.Interface, Sendable {
        public protocol Interface {
            var apiCredentials: AdyenManagementContracts2.Merchants.ApiCredentials { get }
            var billingEntities: AdyenManagementContracts2.Merchants.BillingEntities { get }
            var paymentMethodSettings: AdyenManagementContracts2.Merchants.PaymentMethodSettings { get }
            var payoutSettings: AdyenManagementContracts2.Merchants.PayoutSettings { get }
            var shippingLocations: AdyenManagementContracts2.Merchants.ShippingLocations { get }
            var splitConfigurations: AdyenManagementContracts2.Merchants.SplitConfigurations { get }
            var stores: AdyenManagementContracts2.Merchants.Stores { get }
            var terminalLogos: AdyenManagementContracts2.Merchants.TerminalLogos { get }
            var terminalModels: AdyenManagementContracts2.Merchants.TerminalModels { get }
            var terminalOrders: AdyenManagementContracts2.Merchants.TerminalOrders { get }
            var terminalProducts: AdyenManagementContracts2.Merchants.TerminalProducts { get }
            var terminalSettings: AdyenManagementContracts2.Merchants.TerminalSettings { get }
            var users: AdyenManagementContracts2.Merchants.Users { get }
            var webhooks: AdyenManagementContracts2.Merchants.Webhooks { get }
            var terminalThemes: AdyenManagementContracts2.Merchants.TerminalThemes { get }
            func list(_ query: AdyenManagementContracts2.Merchants.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantResponse
            func create(_ request: AdyenManagementContracts2.Merchants.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateMerchantResponse
            func get(merchantId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Merchant
            func activate(merchantId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.RequestActivationResponse
        }
    }
}

extension AdyenManagementContracts2.Merchants: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
    }
}

extension AdyenManagementContracts2.Merchants.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "activate"
    }
}

extension AdyenManagementContracts2.Merchants {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.Request {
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

extension AdyenManagementContracts2.Merchants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("companyId")
        public var companyId: String
        @Named("businessLineId")
        public var businessLineId: String?
        public var description: String?
        @Named("legalEntityId")
        public var legalEntityId: String?
        @Named("pricingPlan")
        public var pricingPlan: String?
        public var reference: String?
        @Named("salesChannels")
        public var salesChannels: [String]?

        public init(
            companyId: String,
            businessLineId: String? = nil,
            description: String? = nil,
            legalEntityId: String? = nil,
            pricingPlan: String? = nil,
            reference: String? = nil,
            salesChannels: [String]? = nil
        ) {
            self.companyId = companyId
            self.businessLineId = businessLineId
            self.description = description
            self.legalEntityId = legalEntityId
            self.pricingPlan = pricingPlan
            self.reference = reference
            self.salesChannels = salesChannels
        }
    }
}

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
    public struct TerminalOrders: TerminalOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.TerminalOrders.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrdersResponse
            func create(companyId: String, _ request: AdyenManagementContracts1.Companies.TerminalOrders.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
            func get(companyId: String, orderId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
            func update(
                companyId: String,
                orderId: String,
                _ request: AdyenManagementContracts1.Companies.TerminalOrders.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
            func cancel(companyId: String, orderId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.TerminalOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "terminalOrders"
        HTTP.Query.form(AdyenManagementContracts1.Companies.TerminalOrders.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "terminalOrders"
        HTTP.Body.json(AdyenManagementContracts1.Companies.TerminalOrders.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "terminalOrders"
        \.orderId
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "terminalOrders"
        \.orderId
        HTTP.Body.json(AdyenManagementContracts1.Companies.TerminalOrders.Request.Update.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "terminalOrders"
        \.orderId
        "cancel"
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.TerminalOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("customerOrderReference")
        public var customerOrderReference: String?
        public var status: String?
        public var offset: Int32?
        public var limit: Int32?

        public init(customerOrderReference: String? = nil, status: String? = nil, offset: Int32? = nil, limit: Int32? = nil) {
            self.customerOrderReference = customerOrderReference
            self.status = status
            self.offset = offset
            self.limit = limit
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("billingEntityId")
        public var billingEntityId: String?
        @Named("customerOrderReference")
        public var customerOrderReference: String?
        public var items: [Adyen.Management.OrderItem]?
        @Named("orderType")
        public var orderType: String?
        @Named("shippingLocationId")
        public var shippingLocationId: String?
        @Named("taxId")
        public var taxId: String?

        public init(
            billingEntityId: String? = nil,
            customerOrderReference: String? = nil,
            items: [Adyen.Management.OrderItem]? = nil,
            orderType: String? = nil,
            shippingLocationId: String? = nil,
            taxId: String? = nil
        ) {
            self.billingEntityId = billingEntityId
            self.customerOrderReference = customerOrderReference
            self.items = items
            self.orderType = orderType
            self.shippingLocationId = shippingLocationId
            self.taxId = taxId
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("billingEntityId")
        public var billingEntityId: String?
        @Named("customerOrderReference")
        public var customerOrderReference: String?
        public var items: [Adyen.Management.OrderItem]?
        @Named("orderType")
        public var orderType: String?
        @Named("shippingLocationId")
        public var shippingLocationId: String?
        @Named("taxId")
        public var taxId: String?

        public init(
            billingEntityId: String? = nil,
            customerOrderReference: String? = nil,
            items: [Adyen.Management.OrderItem]? = nil,
            orderType: String? = nil,
            shippingLocationId: String? = nil,
            taxId: String? = nil
        ) {
            self.billingEntityId = billingEntityId
            self.customerOrderReference = customerOrderReference
            self.items = items
            self.orderType = orderType
            self.shippingLocationId = shippingLocationId
            self.taxId = taxId
        }
    }
}

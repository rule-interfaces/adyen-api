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
    public struct TerminalOrders: TerminalOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                merchantId: String,
                _ query: AdyenManagementContracts2.Merchants.TerminalOrders.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrdersResponse
            func create(merchantId: String, _ request: AdyenManagementContracts2.Merchants.TerminalOrders.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
            func get(merchantId: String, orderId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
            func update(
                merchantId: String,
                orderId: String,
                _ request: AdyenManagementContracts2.Merchants.TerminalOrders.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
            func cancel(merchantId: String, orderId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalOrders: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.TerminalOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "terminalOrders"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.TerminalOrders.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.TerminalOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "terminalOrders"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.TerminalOrders.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.TerminalOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "terminalOrders"
        \.orderId
    }
}

extension AdyenManagementContracts2.Merchants.TerminalOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "terminalOrders"
        \.orderId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.TerminalOrders.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.TerminalOrders.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "terminalOrders"
        \.orderId
        "cancel"
    }
}

extension AdyenManagementContracts2.Merchants.TerminalOrders {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.TerminalOrders.Request {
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

extension AdyenManagementContracts2.Merchants.TerminalOrders.Request {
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

extension AdyenManagementContracts2.Merchants.TerminalOrders.Request {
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

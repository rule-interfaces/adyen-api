import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalOrder: Hashable, Sendable, JSON.Coded {
        @Named("billingEntity")
        public var billingEntity: Adyen.Management.BillingEntity?
        @Named("customerOrderReference")
        public var customerOrderReference: String?
        public var id: String?
        public var items: [Adyen.Management.OrderItem]?
        @Named("orderDate")
        public var orderDate: String?
        @Named("shippingLocation")
        public var shippingLocation: Adyen.Management.ShippingLocation?
        public var status: String?
        @Named("trackingUrl")
        public var trackingUrl: String?

        public init(
            billingEntity: Adyen.Management.BillingEntity? = nil,
            customerOrderReference: String? = nil,
            id: String? = nil,
            items: [Adyen.Management.OrderItem]? = nil,
            orderDate: String? = nil,
            shippingLocation: Adyen.Management.ShippingLocation? = nil,
            status: String? = nil,
            trackingUrl: String? = nil
        ) {
            self.billingEntity = billingEntity
            self.customerOrderReference = customerOrderReference
            self.id = id
            self.items = items
            self.orderDate = orderDate
            self.shippingLocation = shippingLocation
            self.status = status
            self.trackingUrl = trackingUrl
        }
    }
}

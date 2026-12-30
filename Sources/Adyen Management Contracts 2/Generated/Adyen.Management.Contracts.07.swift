public import Adyen_Management_Types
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
    public struct ShippingLocations: ShippingLocations.Interface, Sendable {
        public protocol Interface {
            func list(
                merchantId: String,
                _ query: AdyenManagementContracts2.Merchants.ShippingLocations.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocationsResponse
            func create(merchantId: String, _ request: AdyenManagementContracts2.Merchants.ShippingLocations.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocation
        }
    }
}

extension AdyenManagementContracts2.Merchants.ShippingLocations: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.ShippingLocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "shippingLocations"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.ShippingLocations.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.ShippingLocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "shippingLocations"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.ShippingLocations.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.ShippingLocations {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.ShippingLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var offset: Int32?
        public var limit: Int32?

        public init(name: String? = nil, offset: Int32? = nil, limit: Int32? = nil) {
            self.name = name
            self.offset = offset
            self.limit = limit
        }
    }
}

extension AdyenManagementContracts2.Merchants.ShippingLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Management.Address?
        public var contact: Adyen.Management.Contact?
        public var id: String?
        public var name: String?

        public init(address: Adyen.Management.Address? = nil, contact: Adyen.Management.Contact? = nil, id: String? = nil, name: String? = nil) {
            self.address = address
            self.contact = contact
            self.id = id
            self.name = name
        }
    }
}

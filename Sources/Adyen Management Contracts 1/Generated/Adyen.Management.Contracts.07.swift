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

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShippingLocations: ShippingLocations.Interface, Sendable {
        public protocol Interface {
            func list(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.ShippingLocations.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocationsResponse
            func create(companyId: String, _ request: AdyenManagementContracts1.Companies.ShippingLocations.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocation
        }
    }
}

extension AdyenManagementContracts1.Companies.ShippingLocations: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.ShippingLocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "shippingLocations"
        HTTP.Query.form(AdyenManagementContracts1.Companies.ShippingLocations.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.ShippingLocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "shippingLocations"
        HTTP.Body.json(AdyenManagementContracts1.Companies.ShippingLocations.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.ShippingLocations {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.ShippingLocations.Request {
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

extension AdyenManagementContracts1.Companies.ShippingLocations.Request {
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

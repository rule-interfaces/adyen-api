public import Adyen_Management_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts2.Merchants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingEntities: BillingEntities.Interface, Sendable {
        public protocol Interface {
            func list(
                merchantId: String,
                _ query: AdyenManagementContracts2.Merchants.BillingEntities.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.BillingEntitiesResponse
        }
    }
}

extension AdyenManagementContracts2.Merchants.BillingEntities: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.BillingEntities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "billingEntities"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.BillingEntities.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.BillingEntities {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.BillingEntities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

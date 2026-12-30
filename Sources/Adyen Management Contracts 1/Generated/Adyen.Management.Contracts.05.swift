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

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingEntities: BillingEntities.Interface, Sendable {
        public protocol Interface {
            func list(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.BillingEntities.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.BillingEntitiesResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.BillingEntities: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.BillingEntities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "billingEntities"
        HTTP.Query.form(AdyenManagementContracts1.Companies.BillingEntities.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.BillingEntities {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.BillingEntities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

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
import JSON

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merchants: Merchants.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String, _ query: AdyenManagementContracts1.Companies.Merchants.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.Merchants: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.Merchants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "merchants"
        HTTP.Query.form(AdyenManagementContracts1.Companies.Merchants.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.Merchants {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.Merchants.Request {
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

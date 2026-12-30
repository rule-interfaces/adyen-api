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
    public struct TerminalProducts: TerminalProducts.Interface, Sendable {
        public protocol Interface {
            func list(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.TerminalProducts.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalProductsResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalProducts: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.TerminalProducts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "terminalProducts"
        HTTP.Query.form(AdyenManagementContracts1.Companies.TerminalProducts.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalProducts {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.TerminalProducts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var country: String
        @Named("terminalModelId")
        public var terminalModelId: String?
        public var offset: Int32?
        public var limit: Int32?

        public init(country: String, terminalModelId: String? = nil, offset: Int32? = nil, limit: Int32? = nil) {
            self.country = country
            self.terminalModelId = terminalModelId
            self.offset = offset
            self.limit = limit
        }
    }
}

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
    public struct TerminalLogos: TerminalLogos.Interface, Sendable {
        public protocol Interface {
            func get(companyId: String, _ query: AdyenManagementContracts1.Companies.TerminalLogos.Request.GetQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
            func update(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.TerminalLogos.Request.UpdateQuery,
                _ request: AdyenManagementContracts1.Companies.TerminalLogos.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalLogos: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.TerminalLogos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "terminalLogos"
        HTTP.Query.form(AdyenManagementContracts1.Companies.TerminalLogos.Request.GetQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalLogos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "terminalLogos"
        HTTP.Query.form(AdyenManagementContracts1.Companies.TerminalLogos.Request.UpdateQuery.self)
        HTTP.Body.json(AdyenManagementContracts1.Companies.TerminalLogos.Request.Update.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalLogos {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.TerminalLogos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalLogos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalLogos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: String?

        public init(data: String? = nil) {
            self.data = data
        }
    }
}

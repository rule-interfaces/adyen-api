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
    public struct TerminalLogos: TerminalLogos.Interface, Sendable {
        public protocol Interface {
            func get(merchantId: String, _ query: AdyenManagementContracts2.Merchants.TerminalLogos.Request.GetQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
            func update(
                merchantId: String,
                _ query: AdyenManagementContracts2.Merchants.TerminalLogos.Request.UpdateQuery,
                _ request: AdyenManagementContracts2.Merchants.TerminalLogos.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalLogos: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.TerminalLogos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "terminalLogos"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.TerminalLogos.Request.GetQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.TerminalLogos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "terminalLogos"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.TerminalLogos.Request.UpdateQuery.self)
        HTTP.Body.json(AdyenManagementContracts2.Merchants.TerminalLogos.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.TerminalLogos {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.TerminalLogos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalLogos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalLogos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: String?

        public init(data: String? = nil) {
            self.data = data
        }
    }
}

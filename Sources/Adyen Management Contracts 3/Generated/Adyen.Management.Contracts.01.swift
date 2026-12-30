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

extension AdyenManagementContracts3.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TerminalLogos: TerminalLogos.Interface, Sendable {
        public protocol Interface {
            func get(storeId: String, _ query: AdyenManagementContracts3.Stores.TerminalLogos.Request.GetQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
            func update(
                storeId: String,
                _ query: AdyenManagementContracts3.Stores.TerminalLogos.Request.UpdateQuery,
                _ request: AdyenManagementContracts3.Stores.TerminalLogos.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
        }
    }
}

extension AdyenManagementContracts3.Stores.TerminalLogos: HTTP.Interface {}

extension AdyenManagementContracts3.Stores.TerminalLogos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/stores"
        \.storeId
        "terminalLogos"
        HTTP.Query.form(AdyenManagementContracts3.Stores.TerminalLogos.Request.GetQuery.self)
    }
}

extension AdyenManagementContracts3.Stores.TerminalLogos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/stores"
        \.storeId
        "terminalLogos"
        HTTP.Query.form(AdyenManagementContracts3.Stores.TerminalLogos.Request.UpdateQuery.self)
        HTTP.Body.json(AdyenManagementContracts3.Stores.TerminalLogos.Request.Update.self)
    }
}

extension AdyenManagementContracts3.Stores.TerminalLogos {
    public enum Request {}
}

extension AdyenManagementContracts3.Stores.TerminalLogos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension AdyenManagementContracts3.Stores.TerminalLogos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension AdyenManagementContracts3.Stores.TerminalLogos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: String?

        public init(data: String? = nil) {
            self.data = data
        }
    }
}

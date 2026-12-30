public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts3.Terminals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TerminalLogos: TerminalLogos.Interface, Sendable {
        public protocol Interface {
            func get(terminalId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
            func update(terminalId: String, _ request: AdyenManagementContracts3.Terminals.TerminalLogos.Request.Update) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo
        }
    }
}

extension AdyenManagementContracts3.Terminals.TerminalLogos: HTTP.Interface {}

extension AdyenManagementContracts3.Terminals.TerminalLogos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/terminals"
        \.terminalId
        "terminalLogos"
    }
}

extension AdyenManagementContracts3.Terminals.TerminalLogos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/terminals"
        \.terminalId
        "terminalLogos"
        HTTP.Body.json(AdyenManagementContracts3.Terminals.TerminalLogos.Request.Update.self)
    }
}

extension AdyenManagementContracts3.Terminals.TerminalLogos {
    public enum Request {}
}

extension AdyenManagementContracts3.Terminals.TerminalLogos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: String?

        public init(data: String? = nil) {
            self.data = data
        }
    }
}

public import Adyen_Terminal_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenTerminalManagementContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FindTerminal: FindTerminal.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenTerminalManagementContracts.API.FindTerminal.RequestValues.CallAsFunction
            ) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.FindTerminalResponse
        }
    }
}

extension AdyenTerminalManagementContracts.API.FindTerminal: HTTP.Interface {}

extension AdyenTerminalManagementContracts.API.FindTerminal.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "postfmapi/terminal/v1/findTerminal"
        HTTP.Body.json(AdyenTerminalManagementContracts.API.FindTerminal.RequestValues.CallAsFunction.self)
    }
}

extension AdyenTerminalManagementContracts.API.FindTerminal {
    public enum RequestValues {}
}

extension AdyenTerminalManagementContracts.API.FindTerminal.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var terminal: String

        public init(terminal: String) {
            self.terminal = terminal
        }
    }
}

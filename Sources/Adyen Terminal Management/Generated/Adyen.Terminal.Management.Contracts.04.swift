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
    public struct GetTerminalDetails: GetTerminalDetails.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenTerminalManagementContracts.API.GetTerminalDetails.RequestValues.CallAsFunction
            ) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.GetTerminalDetailsResponse
        }
    }
}

extension AdyenTerminalManagementContracts.API.GetTerminalDetails: HTTP.Interface {}

extension AdyenTerminalManagementContracts.API.GetTerminalDetails.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "postfmapi/terminal/v1/getTerminalDetails"
        HTTP.Body.json(AdyenTerminalManagementContracts.API.GetTerminalDetails.RequestValues.CallAsFunction.self)
    }
}

extension AdyenTerminalManagementContracts.API.GetTerminalDetails {
    public enum RequestValues {}
}

extension AdyenTerminalManagementContracts.API.GetTerminalDetails.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var terminal: String

        public init(terminal: String) {
            self.terminal = terminal
        }
    }
}

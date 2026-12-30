public import Adyen_Terminal_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenTerminalManagementContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssignTerminals: AssignTerminals.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenTerminalManagementContracts.API.AssignTerminals.RequestValues.CallAsFunction
            ) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.AssignTerminalsResponse
        }
    }
}

extension AdyenTerminalManagementContracts.API.AssignTerminals: HTTP.Interface {}

extension AdyenTerminalManagementContracts.API.AssignTerminals.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "postfmapi/terminal/v1/assignTerminals"
        HTTP.Body.json(AdyenTerminalManagementContracts.API.AssignTerminals.RequestValues.CallAsFunction.self)
    }
}

extension AdyenTerminalManagementContracts.API.AssignTerminals {
    public enum RequestValues {}
}

extension AdyenTerminalManagementContracts.API.AssignTerminals.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("companyAccount")
        public var companyAccount: String
        public var terminals: [String]
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("merchantInventory")
        public var merchantInventory: Bool?
        public var store: String?

        public init(companyAccount: String, terminals: [String], merchantAccount: String? = nil, merchantInventory: Bool? = nil, store: String? = nil) {
            self.companyAccount = companyAccount
            self.terminals = terminals
            self.merchantAccount = merchantAccount
            self.merchantInventory = merchantInventory
            self.store = store
        }
    }
}

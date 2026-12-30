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
    public struct GetTerminalsUnderAccount: GetTerminalsUnderAccount.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount.RequestValues.CallAsFunction
            ) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.GetTerminalsUnderAccountResponse
        }
    }
}

extension AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount: HTTP.Interface {}

extension AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "postfmapi/terminal/v1/getTerminalsUnderAccount"
        HTTP.Body.json(AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount.RequestValues.CallAsFunction.self)
    }
}

extension AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount {
    public enum RequestValues {}
}

extension AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("companyAccount")
        public var companyAccount: String
        @Named("merchantAccount")
        public var merchantAccount: String?
        public var store: String?

        public init(companyAccount: String, merchantAccount: String? = nil, store: String? = nil) {
            self.companyAccount = companyAccount
            self.merchantAccount = merchantAccount
            self.store = store
        }
    }
}

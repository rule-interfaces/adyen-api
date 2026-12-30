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
    public struct GetStoresUnderAccount: GetStoresUnderAccount.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenTerminalManagementContracts.API.GetStoresUnderAccount.RequestValues.CallAsFunction
            ) async throws(Adyen.Terminal.Management.Failure) -> Adyen.Terminal.Management.GetStoresUnderAccountResponse
        }
    }
}

extension AdyenTerminalManagementContracts.API.GetStoresUnderAccount: HTTP.Interface {}

extension AdyenTerminalManagementContracts.API.GetStoresUnderAccount.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "postfmapi/terminal/v1/getStoresUnderAccount"
        HTTP.Body.json(AdyenTerminalManagementContracts.API.GetStoresUnderAccount.RequestValues.CallAsFunction.self)
    }
}

extension AdyenTerminalManagementContracts.API.GetStoresUnderAccount {
    public enum RequestValues {}
}

extension AdyenTerminalManagementContracts.API.GetStoresUnderAccount.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("companyAccount")
        public var companyAccount: String
        @Named("merchantAccount")
        public var merchantAccount: String?

        public init(companyAccount: String, merchantAccount: String? = nil) {
            self.companyAccount = companyAccount
            self.merchantAccount = merchantAccount
        }
    }
}

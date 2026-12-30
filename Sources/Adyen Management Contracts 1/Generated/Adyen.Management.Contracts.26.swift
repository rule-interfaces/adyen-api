public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts1.Me {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateClientKey: GenerateClientKey.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateClientKeyResponse
        }
    }
}

extension AdyenManagementContracts1.Me.GenerateClientKey: HTTP.Interface {}

extension AdyenManagementContracts1.Me.GenerateClientKey.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/me/generateClientKey"
    }
}

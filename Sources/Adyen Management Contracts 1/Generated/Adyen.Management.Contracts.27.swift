public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            var allowedOrigins: AdyenManagementContracts1.Me.AllowedOrigins { get }
            var generateClientKey: AdyenManagementContracts1.Me.GenerateClientKey { get }
            func get() async throws(Adyen.Management.Failure) -> Adyen.Management.MeApiCredential
        }
    }
}

extension AdyenManagementContracts1.Me: HTTP.Interface {}

extension AdyenManagementContracts1.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/me"
    }
}

public import Adyen_Configuration_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GrantAccounts: GrantAccounts.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.CapitalGrantAccount
        }
    }
}

extension AdyenConfigurationContracts.API.GrantAccounts: HTTP.Interface {}

extension AdyenConfigurationContracts.API.GrantAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/grantAccounts"
        \.id
    }
}

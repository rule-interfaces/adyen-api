public import Adyen_Capital_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenCapitalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GrantAccounts: GrantAccounts.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantAccount
        }
    }
}

extension AdyenCapitalContracts.API.GrantAccounts: HTTP.Interface {}

extension AdyenCapitalContracts.API.GrantAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/grantAccounts"
        \.id
    }
}

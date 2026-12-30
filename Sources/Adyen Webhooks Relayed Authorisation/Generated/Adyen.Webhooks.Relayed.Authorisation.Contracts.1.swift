public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenWebhooksRelayedAuthorisationContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
        }
    }
}

extension AdyenWebhooksRelayedAuthorisationContracts.API: HTTP.Interface {}

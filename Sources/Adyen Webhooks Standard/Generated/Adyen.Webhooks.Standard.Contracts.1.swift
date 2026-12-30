public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenWebhooksStandardContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
        }
    }
}

extension AdyenWebhooksStandardContracts.API: HTTP.Interface {}

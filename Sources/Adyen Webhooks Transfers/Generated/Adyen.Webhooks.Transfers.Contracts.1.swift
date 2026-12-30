public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenWebhooksTransfersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
        }
    }
}

extension AdyenWebhooksTransfersContracts.API: HTTP.Interface {}

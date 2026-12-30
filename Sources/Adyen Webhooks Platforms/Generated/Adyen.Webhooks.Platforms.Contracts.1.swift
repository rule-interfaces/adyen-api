public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenWebhooksPlatformsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
        }
    }
}

extension AdyenWebhooksPlatformsContracts.API: HTTP.Interface {}

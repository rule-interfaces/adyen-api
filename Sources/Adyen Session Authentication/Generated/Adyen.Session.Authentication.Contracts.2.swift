public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenSessionAuthenticationContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var sessions: AdyenSessionAuthenticationContracts.API.Sessions { get }
        }
    }
}

extension AdyenSessionAuthenticationContracts.API: HTTP.Interface {}

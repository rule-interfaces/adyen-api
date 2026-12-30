public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenSoftPOSContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var auth: AdyenSoftPOSContracts.API.Auth { get }
        }
    }
}

extension AdyenSoftPOSContracts.API: HTTP.Interface {}

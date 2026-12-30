public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenSoftPOSContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var certificate: AdyenSoftPOSContracts.API.Auth.Certificate { get }
        }
    }
}

extension AdyenSoftPOSContracts.API.Auth: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenA2AContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ideal: Ideal.Interface, Sendable {
        public protocol Interface {
            var profile: AdyenA2AContracts.API.Ideal.Profile { get }
        }
    }
}

extension AdyenA2AContracts.API.Ideal: HTTP.Interface {}

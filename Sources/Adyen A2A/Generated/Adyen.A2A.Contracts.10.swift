public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenA2AContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var ideal: AdyenA2AContracts.API.Ideal { get }
            var payments: AdyenA2AContracts.API.Payments { get }
        }
    }
}

extension AdyenA2AContracts.API: HTTP.Interface {}

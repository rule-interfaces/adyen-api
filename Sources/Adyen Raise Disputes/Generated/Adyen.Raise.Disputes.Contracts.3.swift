public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenRaiseDisputesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var disputes: AdyenRaiseDisputesContracts.API.Disputes { get }
        }
    }
}

extension AdyenRaiseDisputesContracts.API: HTTP.Interface {}

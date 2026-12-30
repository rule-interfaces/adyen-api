public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPaymentsAppContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var merchants: AdyenPaymentsAppContracts.API.Merchants { get }
        }
    }
}

extension AdyenPaymentsAppContracts.API: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenA2AContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var cancel: AdyenA2AContracts.API.Payments.Cancel { get }
            var confirm: AdyenA2AContracts.API.Payments.Confirm { get }
            var details: AdyenA2AContracts.API.Payments.Details { get }
        }
    }
}

extension AdyenA2AContracts.API.Payments: HTTP.Interface {}

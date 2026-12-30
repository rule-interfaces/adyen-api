public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenCheckoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplePay: ApplePay.Interface, Sendable {
        public protocol Interface {
            var sessions: AdyenCheckoutContracts.API.ApplePay.Sessions { get }
        }
    }
}

extension AdyenCheckoutContracts.API.ApplePay: HTTP.Interface {}

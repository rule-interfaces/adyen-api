public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenCheckoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Paypal: Paypal.Interface, Sendable {
        public protocol Interface {
            var updateOrder: AdyenCheckoutContracts.API.Paypal.UpdateOrder { get }
        }
    }
}

extension AdyenCheckoutContracts.API.Paypal: HTTP.Interface {}

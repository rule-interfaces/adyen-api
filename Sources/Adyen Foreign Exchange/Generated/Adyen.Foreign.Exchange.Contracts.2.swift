public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenForeignExchangeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rates: Rates.Interface, Sendable {
        public protocol Interface {
            var calculate: AdyenForeignExchangeContracts.API.Rates.Calculate { get }
        }
    }
}

extension AdyenForeignExchangeContracts.API.Rates: HTTP.Interface {}

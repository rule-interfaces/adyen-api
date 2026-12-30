public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenForeignExchangeContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var rates: AdyenForeignExchangeContracts.API.Rates { get }
        }
    }
}

extension AdyenForeignExchangeContracts.API: HTTP.Interface {}

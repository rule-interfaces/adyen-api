public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenTransfersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var grants: AdyenTransfersContracts.API.Grants { get }
            var transactions: AdyenTransfersContracts.API.Transactions { get }
            var transfers: AdyenTransfersContracts.API.Transfers { get }
            var cashouts: AdyenTransfersContracts.API.Cashouts { get }
        }
    }
}

extension AdyenTransfersContracts.API: HTTP.Interface {}

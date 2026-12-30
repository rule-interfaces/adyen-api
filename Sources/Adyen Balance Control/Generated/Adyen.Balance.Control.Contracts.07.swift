public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenBalanceControlContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var balanceOverview: AdyenBalanceControlContracts.API.BalanceOverview { get }
            var balanceTransfers: AdyenBalanceControlContracts.API.BalanceTransfers { get }
        }
    }
}

extension AdyenBalanceControlContracts.API: HTTP.Interface {}

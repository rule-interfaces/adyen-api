public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenBalanceControlContracts.API.BalanceOverview {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merchants: Merchants.Interface, Sendable {
        public protocol Interface {
            var balances: AdyenBalanceControlContracts.API.BalanceOverview.Merchants.Balances { get }
        }
    }
}

extension AdyenBalanceControlContracts.API.BalanceOverview.Merchants: HTTP.Interface {}

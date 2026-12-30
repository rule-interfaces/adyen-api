public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenBalanceControlContracts.API.BalanceOverview {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Companies: Companies.Interface, Sendable {
        public protocol Interface {
            var balances: AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances { get }
        }
    }
}

extension AdyenBalanceControlContracts.API.BalanceOverview.Companies: HTTP.Interface {}

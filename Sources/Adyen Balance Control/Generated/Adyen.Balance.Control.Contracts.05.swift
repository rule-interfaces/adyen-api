public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenBalanceControlContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BalanceOverview: BalanceOverview.Interface, Sendable {
        public protocol Interface {
            var companies: AdyenBalanceControlContracts.API.BalanceOverview.Companies { get }
            var merchants: AdyenBalanceControlContracts.API.BalanceOverview.Merchants { get }
        }
    }
}

extension AdyenBalanceControlContracts.API.BalanceOverview: HTTP.Interface {}

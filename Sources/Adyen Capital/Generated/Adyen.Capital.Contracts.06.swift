public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenCapitalContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var dynamicOffers: AdyenCapitalContracts.API.DynamicOffers { get }
            var grantAccounts: AdyenCapitalContracts.API.GrantAccounts { get }
            var grantOffers: AdyenCapitalContracts.API.GrantOffers { get }
            var grants: AdyenCapitalContracts.API.Grants { get }
        }
    }
}

extension AdyenCapitalContracts.API: HTTP.Interface {}

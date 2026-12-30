public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenConfigurationContracts.API.BalancePlatforms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var settings: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings { get }
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks: HTTP.Interface {}

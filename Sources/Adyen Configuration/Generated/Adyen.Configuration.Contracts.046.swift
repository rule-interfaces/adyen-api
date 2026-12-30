public import Adyen_Configuration_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BalancePlatforms: BalancePlatforms.Interface, Sendable {
        public protocol Interface {
            var payoutSchedules: AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules { get }
            var webhooks: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks { get }
            var accountHolders: AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders { get }
            var transactionRules: AdyenConfigurationContracts.API.BalancePlatforms.TransactionRules { get }
            var transferLimits: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits { get }
            func get(balancePlatformId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalancePlatform
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalancePlatforms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform {
    public struct Webhooks: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public var webhooks: Adyen.Configuration.Path.BalancePlatform.Webhooks { .init(contract: contract, balancePlatformId: balancePlatformId) }
}

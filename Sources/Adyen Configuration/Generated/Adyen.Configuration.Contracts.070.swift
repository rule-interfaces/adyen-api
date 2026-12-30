public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct BalancePlatforms: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var balancePlatforms: Adyen.Configuration.Path.BalancePlatforms { .init(contract: contract) }
}

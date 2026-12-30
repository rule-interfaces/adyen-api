public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct BalancePlatform: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
    }
}

extension Adyen.Configuration.Path {
    public func balancePlatform(_ balancePlatformId: String) -> Adyen.Configuration.Path.BalancePlatform { .init(contract: contract, balancePlatformId: balancePlatformId) }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalancePlatform { try await self.contract.balancePlatforms.get(balancePlatformId: self.balancePlatformId) }
}

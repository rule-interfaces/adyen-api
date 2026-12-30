public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform {
    public struct PayoutSchedule: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
        package let id: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public func payoutSchedule(_ id: String) -> Adyen.Configuration.Path.BalancePlatform.PayoutSchedule { .init(contract: contract, balancePlatformId: balancePlatformId, id: id) }
}

extension Adyen.Configuration.Path.BalancePlatform.PayoutSchedule {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalancePlatformConfiguration {
        try await self.contract.balancePlatforms.payoutSchedules.get(balancePlatformId: self.balancePlatformId, id: self.id)
    }
}

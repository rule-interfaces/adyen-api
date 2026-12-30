public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform {
    public struct PayoutSchedules: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public var payoutSchedules: Adyen.Configuration.Path.BalancePlatform.PayoutSchedules { .init(contract: contract, balancePlatformId: balancePlatformId) }
}

extension Adyen.Configuration.Path.BalancePlatform.PayoutSchedules {
    public func list(countryCode: String? = nil, currency: String? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalancePlatformConfigurations {
        try await self.contract.balancePlatforms.payoutSchedules.list(
            balancePlatformId: self.balancePlatformId,
            AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.Request.ListQuery(countryCode: countryCode, currency: currency)
        )
    }
}

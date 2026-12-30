public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform {
    public struct TransferLimit: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
        package let transferLimitId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public func transferLimit(_ transferLimitId: String) -> Adyen.Configuration.Path.BalancePlatform.TransferLimit {
        .init(contract: contract, balancePlatformId: balancePlatformId, transferLimitId: transferLimitId)
    }
}

extension Adyen.Configuration.Path.BalancePlatform.TransferLimit {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimit {
        try await self.contract.balancePlatforms.transferLimits.get(balancePlatformId: self.balancePlatformId, transferLimitId: self.transferLimitId)
    }

    public func delete() async throws(Adyen.Configuration.Failure) {
        try await self.contract.balancePlatforms.transferLimits.delete(balancePlatformId: self.balancePlatformId, transferLimitId: self.transferLimitId)
    }
}

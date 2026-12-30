public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform {
    public struct AccountHolders: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public var accountHolders: Adyen.Configuration.Path.BalancePlatform.AccountHolders { .init(contract: contract, balancePlatformId: balancePlatformId) }
}

extension Adyen.Configuration.Path.BalancePlatform.AccountHolders {
    public func list(offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedAccountHoldersResponse {
        try await self.contract.balancePlatforms.accountHolders.list(
            balancePlatformId: self.balancePlatformId,
            AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders.Request.ListQuery(offset: offset, limit: limit)
        )
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.AccountHolder {
    public struct BalanceAccounts: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path.AccountHolder {
    public var balanceAccounts: Adyen.Configuration.Path.AccountHolder.BalanceAccounts { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.AccountHolder.BalanceAccounts {
    public func list(offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedBalanceAccountsResponse {
        try await self.contract.accountHolders.balanceAccounts.list(id: self.id, AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts.Request.ListQuery(offset: offset, limit: limit))
    }
}

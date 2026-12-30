public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount.TransferLimits {
    public struct Current: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount.TransferLimits {
    public var current: Adyen.Configuration.Path.BalanceAccount.TransferLimits.Current { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.TransferLimits.Current {
    public func list(
        scope: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.Scope? = nil,
        transferType: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.TransferType? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimitListResponse {
        try await self.contract.balanceAccounts.transferLimits.current.list(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery(scope: scope, transferType: transferType)
        )
    }
}

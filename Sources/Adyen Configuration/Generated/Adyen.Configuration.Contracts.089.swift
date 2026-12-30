public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount.Sweep {
    public struct Executions: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
        package let sweepId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount.Sweep {
    public var executions: Adyen.Configuration.Path.BalanceAccount.Sweep.Executions { .init(contract: contract, balanceAccountId: balanceAccountId, sweepId: sweepId) }
}

extension Adyen.Configuration.Path.BalanceAccount.Sweep.Executions {
    public func list(results: String? = nil, limit: Int32? = nil, cursor: String? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PayoutSweepExecutions {
        try await self.contract.balanceAccounts.sweeps.executions.list(
            balanceAccountId: self.balanceAccountId,
            sweepId: self.sweepId,
            AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions.Request.ListQuery(results: results, limit: limit, cursor: cursor)
        )
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount.PayoutSchedule {
    public struct Executions: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
        package let id: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount.PayoutSchedule {
    public var executions: Adyen.Configuration.Path.BalanceAccount.PayoutSchedule.Executions { .init(contract: contract, balanceAccountId: balanceAccountId, id: id) }
}

extension Adyen.Configuration.Path.BalanceAccount.PayoutSchedule.Executions {
    public func list(offset: Int32, results: String? = nil, limit: Int32? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PayoutScheduleExecutions {
        try await self.contract.balanceAccounts.payoutSchedules.executions.list(
            balanceAccountId: self.balanceAccountId,
            id: self.id,
            AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions.Request.ListQuery(offset: offset, results: results, limit: limit)
        )
    }
}

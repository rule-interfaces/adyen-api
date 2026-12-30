public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct Sweeps: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public var sweeps: Adyen.Configuration.Path.BalanceAccount.Sweeps { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.Sweeps {
    public func list(offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceSweepConfigurationsResponse {
        try await self.contract.balanceAccounts.sweeps.list(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.ListQuery(offset: offset, limit: limit)
        )
    }

    public func create(
        counterparty: Adyen.Configuration.SweepCounterparty,
        currency: String,
        schedule: Adyen.Configuration.SweepSchedule,
        category: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Category? = nil,
        description: String? = nil,
        priorities: [AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Priorities]? = nil,
        reason: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Reason? = nil,
        reasonDetail: String? = nil,
        reference: String? = nil,
        referenceForBeneficiary: String? = nil,
        status: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Status? = nil,
        sweepAmount: Adyen.Configuration.Amount? = nil,
        targetAmount: Adyen.Configuration.Amount? = nil,
        triggerAmount: Adyen.Configuration.Amount? = nil,
        type: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.TypeValue? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SweepConfigurationV2 {
        try await self.contract.balanceAccounts.sweeps.create(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create(
                counterparty: counterparty,
                currency: currency,
                schedule: schedule,
                category: category,
                description: description,
                priorities: priorities,
                reason: reason,
                reasonDetail: reasonDetail,
                reference: reference,
                referenceForBeneficiary: referenceForBeneficiary,
                status: status,
                sweepAmount: sweepAmount,
                targetAmount: targetAmount,
                triggerAmount: triggerAmount,
                type: type
            )
        )
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct Sweep: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
        package let sweepId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public func sweep(_ sweepId: String) -> Adyen.Configuration.Path.BalanceAccount.Sweep { .init(contract: contract, balanceAccountId: balanceAccountId, sweepId: sweepId) }
}

extension Adyen.Configuration.Path.BalanceAccount.Sweep {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SweepConfigurationV2 {
        try await self.contract.balanceAccounts.sweeps.get(balanceAccountId: self.balanceAccountId, sweepId: self.sweepId)
    }

    public func update(
        category: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Category? = nil,
        counterparty: Adyen.Configuration.SweepCounterparty? = nil,
        currency: String? = nil,
        description: String? = nil,
        id: String? = nil,
        priorities: [AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Priorities]? = nil,
        reason: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Reason? = nil,
        reasonDetail: String? = nil,
        reference: String? = nil,
        referenceForBeneficiary: String? = nil,
        schedule: Adyen.Configuration.SweepSchedule? = nil,
        status: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Status? = nil,
        sweepAmount: Adyen.Configuration.Amount? = nil,
        targetAmount: Adyen.Configuration.Amount? = nil,
        triggerAmount: Adyen.Configuration.Amount? = nil,
        type: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.TypeValue? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SweepConfigurationV2 {
        try await self.contract.balanceAccounts.sweeps.update(
            balanceAccountId: self.balanceAccountId,
            sweepId: self.sweepId,
            AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update(
                category: category,
                counterparty: counterparty,
                currency: currency,
                description: description,
                id: id,
                priorities: priorities,
                reason: reason,
                reasonDetail: reasonDetail,
                reference: reference,
                referenceForBeneficiary: referenceForBeneficiary,
                schedule: schedule,
                status: status,
                sweepAmount: sweepAmount,
                targetAmount: targetAmount,
                triggerAmount: triggerAmount,
                type: type
            )
        )
    }

    public func delete() async throws(Adyen.Configuration.Failure) { try await self.contract.balanceAccounts.sweeps.delete(balanceAccountId: self.balanceAccountId, sweepId: self.sweepId) }
}

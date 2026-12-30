public import Adyen_Configuration_Types
public import JSON

extension Adyen.Configuration.Path.BalanceAccount {
    public struct RecurringTopUp: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
        package let topUpId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public func recurringTopUp(_ topUpId: String) -> Adyen.Configuration.Path.BalanceAccount.RecurringTopUp { .init(contract: contract, balanceAccountId: balanceAccountId, topUpId: topUpId) }
}

extension Adyen.Configuration.Path.BalanceAccount.RecurringTopUp {
    public func update(
        description: String? = nil,
        referenceForBeneficiary: String? = nil,
        status: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update.Status? = nil,
        topUpAmount: Adyen.Configuration.TopUpAmountUpdate? = nil,
        trigger: Adyen.Configuration.TriggerUpdate? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RecurringTopUp {
        try await self.contract.balanceAccounts.recurringTopUps.update(
            balanceAccountId: self.balanceAccountId,
            topUpId: self.topUpId,
            AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update(
                description: description,
                referenceForBeneficiary: referenceForBeneficiary,
                status: status,
                topUpAmount: topUpAmount,
                trigger: trigger
            )
        )
    }

    public func delete() async throws(Adyen.Configuration.Failure) -> JSON {
        try await self.contract.balanceAccounts.recurringTopUps.delete(balanceAccountId: self.balanceAccountId, topUpId: self.topUpId)
    }
}

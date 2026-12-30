public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct RecurringTopUps: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public var recurringTopUps: Adyen.Configuration.Path.BalanceAccount.RecurringTopUps { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.RecurringTopUps {
    public func list(limit: Int32? = nil, cursor: String? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RecurringTopUpsResult {
        try await self.contract.balanceAccounts.recurringTopUps.list(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.ListQuery(limit: limit, cursor: cursor)
        )
    }

    public func create(
        counterparty: Adyen.Configuration.TopUpCounterparty,
        description: String,
        topUpAmount: Adyen.Configuration.TopUpAmount,
        trigger: Adyen.Configuration.Trigger,
        referenceForBeneficiary: String? = nil,
        status: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create.Status? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RecurringTopUp {
        try await self.contract.balanceAccounts.recurringTopUps.create(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create(
                counterparty: counterparty,
                description: description,
                topUpAmount: topUpAmount,
                trigger: trigger,
                referenceForBeneficiary: referenceForBeneficiary,
                status: status
            )
        )
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct PayoutSchedule: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
        package let id: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public func payoutSchedule(_ id: String) -> Adyen.Configuration.Path.BalanceAccount.PayoutSchedule { .init(contract: contract, balanceAccountId: balanceAccountId, id: id) }
}

extension Adyen.Configuration.Path.BalanceAccount.PayoutSchedule {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfiguration {
        try await self.contract.balanceAccounts.payoutSchedules.get(balanceAccountId: self.balanceAccountId, id: self.id)
    }

    public func update(
        description: String? = nil,
        enabled: Bool? = nil,
        frequency: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update.Frequency? = nil,
        frequencyValue: Int32? = nil,
        maxPayoutAmount: Int64? = nil,
        minPayoutAmount: Int64? = nil,
        reference: String? = nil,
        referenceForBeneficiary: String? = nil,
        retainedAmount: Int64? = nil,
        salesDayClosingTime: String? = nil,
        transferInstrumentId: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfiguration {
        try await self.contract.balanceAccounts.payoutSchedules.update(
            balanceAccountId: self.balanceAccountId,
            id: self.id,
            AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update(
                description: description,
                enabled: enabled,
                frequency: frequency,
                frequencyValue: frequencyValue,
                maxPayoutAmount: maxPayoutAmount,
                minPayoutAmount: minPayoutAmount,
                reference: reference,
                referenceForBeneficiary: referenceForBeneficiary,
                retainedAmount: retainedAmount,
                salesDayClosingTime: salesDayClosingTime,
                transferInstrumentId: transferInstrumentId
            )
        )
    }

    public func delete() async throws(Adyen.Configuration.Failure) { try await self.contract.balanceAccounts.payoutSchedules.delete(balanceAccountId: self.balanceAccountId, id: self.id) }
}

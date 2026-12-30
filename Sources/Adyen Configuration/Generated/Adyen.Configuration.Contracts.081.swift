public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct PayoutSchedules: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public var payoutSchedules: Adyen.Configuration.Path.BalanceAccount.PayoutSchedules { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.PayoutSchedules {
    public func list(currency: String? = nil, cursor: String? = nil, limit: Int32? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfigurations {
        try await self.contract.balanceAccounts.payoutSchedules.list(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.ListQuery(currency: currency, cursor: cursor, limit: limit)
        )
    }

    public func create(
        balancePlatformPayoutScheduleId: String,
        transferInstrumentId: String,
        currency: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        frequency: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create.Frequency? = nil,
        frequencyValue: Int32? = nil,
        maxPayoutAmount: Int64? = nil,
        minPayoutAmount: Int64? = nil,
        reference: String? = nil,
        referenceForBeneficiary: String? = nil,
        retainedAmount: Int64? = nil,
        salesDayClosingTime: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfiguration {
        try await self.contract.balanceAccounts.payoutSchedules.create(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create(
                balancePlatformPayoutScheduleId: balancePlatformPayoutScheduleId,
                transferInstrumentId: transferInstrumentId,
                currency: currency,
                description: description,
                enabled: enabled,
                frequency: frequency,
                frequencyValue: frequencyValue,
                maxPayoutAmount: maxPayoutAmount,
                minPayoutAmount: minPayoutAmount,
                reference: reference,
                referenceForBeneficiary: referenceForBeneficiary,
                retainedAmount: retainedAmount,
                salesDayClosingTime: salesDayClosingTime
            )
        )
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct BalanceAccount: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path {
    public func balanceAccount(_ balanceAccountId: String) -> Adyen.Configuration.Path.BalanceAccount { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public func closeSalesDay() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.CloseSalesDayResponse {
        try await self.contract.balanceAccounts.closeSalesDay(balanceAccountId: self.balanceAccountId)
    }

    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccount { try await self.contract.balanceAccounts.get(balanceAccountId: self.balanceAccountId) }

    public func update(
        accountHolderId: String? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        platformPaymentConfiguration: Adyen.Configuration.PlatformPaymentConfiguration? = nil,
        reference: String? = nil,
        status: AdyenConfigurationContracts.API.BalanceAccounts.Request.Update.Status? = nil,
        timeZone: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccount {
        try await self.contract.balanceAccounts.update(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.Request.Update(
                accountHolderId: accountHolderId,
                description: description,
                metadata: metadata,
                platformPaymentConfiguration: platformPaymentConfiguration,
                reference: reference,
                status: status,
                timeZone: timeZone
            )
        )
    }
}

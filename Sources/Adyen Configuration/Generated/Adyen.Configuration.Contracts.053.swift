public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct BalanceAccounts: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var balanceAccounts: Adyen.Configuration.Path.BalanceAccounts { .init(contract: contract) }
}

extension Adyen.Configuration.Path.BalanceAccounts {
    public func create(
        accountHolderId: String,
        defaultCurrencyCode: String? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        migratedAccountCode: String? = nil,
        platformPaymentConfiguration: Adyen.Configuration.PlatformPaymentConfiguration? = nil,
        reference: String? = nil,
        timeZone: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccount {
        try await self.contract.balanceAccounts.create(
            AdyenConfigurationContracts.API.BalanceAccounts.Request.Create(
                accountHolderId: accountHolderId,
                defaultCurrencyCode: defaultCurrencyCode,
                description: description,
                metadata: metadata,
                migratedAccountCode: migratedAccountCode,
                platformPaymentConfiguration: platformPaymentConfiguration,
                reference: reference,
                timeZone: timeZone
            )
        )
    }
}

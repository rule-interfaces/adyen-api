public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct TransactionRules: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public var transactionRules: Adyen.Configuration.Path.BalanceAccount.TransactionRules { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.TransactionRules {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRulesResponse {
        try await self.contract.balanceAccounts.transactionRules.list(balanceAccountId: self.balanceAccountId)
    }
}

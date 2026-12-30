public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct TransferLimit: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
        package let transferLimitId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public func transferLimit(_ transferLimitId: String) -> Adyen.Configuration.Path.BalanceAccount.TransferLimit {
        .init(contract: contract, balanceAccountId: balanceAccountId, transferLimitId: transferLimitId)
    }
}

extension Adyen.Configuration.Path.BalanceAccount.TransferLimit {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimit {
        try await self.contract.balanceAccounts.transferLimits.get(balanceAccountId: self.balanceAccountId, transferLimitId: self.transferLimitId)
    }

    public func delete() async throws(Adyen.Configuration.Failure) {
        try await self.contract.balanceAccounts.transferLimits.delete(balanceAccountId: self.balanceAccountId, transferLimitId: self.transferLimitId)
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount.TransferLimits {
    public struct Approve: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount.TransferLimits {
    public var approve: Adyen.Configuration.Path.BalanceAccount.TransferLimits.Approve { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.TransferLimits.Approve {
    public func callAsFunction(transferLimitIds: [String], wwwAuthenticate: String? = nil) async throws(Adyen.Configuration.Failure) {
        try await self.contract.balanceAccounts.transferLimits.approve(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunctionHeaders(wwwAuthenticate: wwwAuthenticate),
            AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunction(transferLimitIds: transferLimitIds)
        )
    }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalanceAccount {
    public struct PaymentInstruments: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public var paymentInstruments: Adyen.Configuration.Path.BalanceAccount.PaymentInstruments { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.PaymentInstruments {
    public func list(offset: Int32? = nil, limit: Int32? = nil, status: String? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedPaymentInstrumentsResponse {
        try await self.contract.balanceAccounts.paymentInstruments.list(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments.Request.ListQuery(offset: offset, limit: limit, status: status)
        )
    }
}

public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path.BalanceOverview.Merchant {
    public struct Balances: Sendable {
        package let contract: AdyenBalanceControlContracts.API
        package let merchantAccountCode: String
    }
}

extension Adyen.Balance.Control.Path.BalanceOverview.Merchant {
    public var balances: Adyen.Balance.Control.Path.BalanceOverview.Merchant.Balances { .init(contract: contract, merchantAccountCode: merchantAccountCode) }
}

extension Adyen.Balance.Control.Path.BalanceOverview.Merchant.Balances {
    public func list(currency: String) async throws(Adyen.Balance.Control.Failure) -> Adyen.Balance.Control.MerchantBalance {
        try await self.contract.balanceOverview.merchants.balances.list(
            merchantAccountCode: self.merchantAccountCode,
            AdyenBalanceControlContracts.API.BalanceOverview.Merchants.Balances.Request.ListQuery(currency: currency)
        )
    }
}

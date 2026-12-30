public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path.BalanceOverview.Company {
    public struct Balances: Sendable {
        package let contract: AdyenBalanceControlContracts.API
        package let companyAccountCode: String
    }
}

extension Adyen.Balance.Control.Path.BalanceOverview.Company {
    public var balances: Adyen.Balance.Control.Path.BalanceOverview.Company.Balances { .init(contract: contract, companyAccountCode: companyAccountCode) }
}

extension Adyen.Balance.Control.Path.BalanceOverview.Company.Balances {
    public func list(currency: String) async throws(Adyen.Balance.Control.Failure) -> Adyen.Balance.Control.CompanyBalances {
        try await self.contract.balanceOverview.companies.balances.list(
            companyAccountCode: self.companyAccountCode,
            AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances.Request.ListQuery(currency: currency)
        )
    }
}

public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path.BalanceOverview {
    public struct Company: Sendable {
        package let contract: AdyenBalanceControlContracts.API
        package let companyAccountCode: String
    }
}

extension Adyen.Balance.Control.Path.BalanceOverview {
    public func company(_ companyAccountCode: String) -> Adyen.Balance.Control.Path.BalanceOverview.Company { .init(contract: contract, companyAccountCode: companyAccountCode) }
}

public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path.BalanceOverview {
    public struct Merchant: Sendable {
        package let contract: AdyenBalanceControlContracts.API
        package let merchantAccountCode: String
    }
}

extension Adyen.Balance.Control.Path.BalanceOverview {
    public func merchant(_ merchantAccountCode: String) -> Adyen.Balance.Control.Path.BalanceOverview.Merchant { .init(contract: contract, merchantAccountCode: merchantAccountCode) }
}

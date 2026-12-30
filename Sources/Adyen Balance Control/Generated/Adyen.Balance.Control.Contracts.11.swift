public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path.BalanceOverview {
    public struct Merchants: Sendable {
        package let contract: AdyenBalanceControlContracts.API
    }
}

extension Adyen.Balance.Control.Path.BalanceOverview {
    public var merchants: Adyen.Balance.Control.Path.BalanceOverview.Merchants { .init(contract: contract) }
}

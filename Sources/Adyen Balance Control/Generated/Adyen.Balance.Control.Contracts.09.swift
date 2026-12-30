public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path {
    public struct BalanceOverview: Sendable {
        package let contract: AdyenBalanceControlContracts.API
    }
}

extension Adyen.Balance.Control.Path {
    public var balanceOverview: Adyen.Balance.Control.Path.BalanceOverview { .init(contract: contract) }
}

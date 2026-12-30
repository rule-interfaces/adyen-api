public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path.BalanceOverview {
    public struct Companies: Sendable {
        package let contract: AdyenBalanceControlContracts.API
    }
}

extension Adyen.Balance.Control.Path.BalanceOverview {
    public var companies: Adyen.Balance.Control.Path.BalanceOverview.Companies { .init(contract: contract) }
}

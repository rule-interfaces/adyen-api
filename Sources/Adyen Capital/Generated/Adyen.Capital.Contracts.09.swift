public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct GrantAccounts: Sendable {
        package let contract: AdyenCapitalContracts.API
    }
}

extension Adyen.Capital.Path {
    public var grantAccounts: Adyen.Capital.Path.GrantAccounts { .init(contract: contract) }
}

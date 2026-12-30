public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct GrantAccounts: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var grantAccounts: Adyen.Configuration.Path.GrantAccounts { .init(contract: contract) }
}

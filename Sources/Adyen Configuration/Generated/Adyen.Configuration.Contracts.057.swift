public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct NetworkTokens: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var networkTokens: Adyen.Configuration.Path.NetworkTokens { .init(contract: contract) }
}

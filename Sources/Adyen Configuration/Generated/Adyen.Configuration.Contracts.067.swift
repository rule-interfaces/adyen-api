public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct TransferRoutes: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var transferRoutes: Adyen.Configuration.Path.TransferRoutes { .init(contract: contract) }
}

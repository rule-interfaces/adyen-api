public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct Pins: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var pins: Adyen.Configuration.Path.Pins { .init(contract: contract) }
}

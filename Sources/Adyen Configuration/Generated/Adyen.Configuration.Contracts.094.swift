public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct Cardorder: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path {
    public func cardorder(_ id: String) -> Adyen.Configuration.Path.Cardorder { .init(contract: contract, id: id) }
}

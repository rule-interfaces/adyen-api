public import Adyen_Configuration_Types

extension Adyen.Configuration {
    public struct Path: Sendable {
        package let contract: AdyenConfigurationContracts.API

        public init(_ api: AdyenConfigurationContracts.API) { contract = api }
    }
}

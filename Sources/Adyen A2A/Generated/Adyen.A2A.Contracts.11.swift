public import Adyen_A2A_Types

extension Adyen.A2A {
    public struct Path: Sendable {
        package let contract: AdyenA2AContracts.API

        public init(_ api: AdyenA2AContracts.API) { contract = api }
    }
}

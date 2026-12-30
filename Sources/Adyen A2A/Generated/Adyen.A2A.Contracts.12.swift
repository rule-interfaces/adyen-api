public import Adyen_A2A_Types

extension Adyen.A2A.Path {
    public struct Ideal: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path {
    public var ideal: Adyen.A2A.Path.Ideal { .init(contract: contract) }
}

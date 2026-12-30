public import Adyen_A2A_Types

extension Adyen.A2A.Path {
    public struct Payments: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path {
    public var payments: Adyen.A2A.Path.Payments { .init(contract: contract) }
}

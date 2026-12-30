public import Adyen_A2A_Types

extension Adyen.A2A.Path.Ideal {
    public struct Profile: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path.Ideal {
    public var profile: Adyen.A2A.Path.Ideal.Profile { .init(contract: contract) }
}

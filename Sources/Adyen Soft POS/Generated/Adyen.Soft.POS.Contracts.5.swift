public import Adyen_Soft_POS_Types

extension Adyen.Soft.POS.Path {
    public struct Auth: Sendable {
        package let contract: AdyenSoftPOSContracts.API
    }
}

extension Adyen.Soft.POS.Path {
    public var auth: Adyen.Soft.POS.Path.Auth { .init(contract: contract) }
}

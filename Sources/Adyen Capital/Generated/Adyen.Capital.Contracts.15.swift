public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct Grant: Sendable {
        package let contract: AdyenCapitalContracts.API
        package let grantId: String
    }
}

extension Adyen.Capital.Path {
    public func grant(_ grantId: String) -> Adyen.Capital.Path.Grant { .init(contract: contract, grantId: grantId) }
}

extension Adyen.Capital.Path.Grant {
    public func get() async throws(Adyen.Capital.Failure) -> Adyen.Capital.Grant { try await self.contract.grants.get(grantId: self.grantId) }
}

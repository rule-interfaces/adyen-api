public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct GrantOffer: Sendable {
        package let contract: AdyenCapitalContracts.API
        package let id: String
    }
}

extension Adyen.Capital.Path {
    public func grantOffer(_ id: String) -> Adyen.Capital.Path.GrantOffer { .init(contract: contract, id: id) }
}

extension Adyen.Capital.Path.GrantOffer {
    public func get() async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantOffer { try await self.contract.grantOffers.get(id: self.id) }
}

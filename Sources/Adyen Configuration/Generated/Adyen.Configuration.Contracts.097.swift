public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct GrantOffer: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let grantOfferId: String
    }
}

extension Adyen.Configuration.Path {
    public func grantOffer(_ grantOfferId: String) -> Adyen.Configuration.Path.GrantOffer { .init(contract: contract, grantOfferId: grantOfferId) }
}

extension Adyen.Configuration.Path.GrantOffer {
    @available(*, deprecated, message: "Use the `/grantOffers/{id}` endpoint from the [Capital API](https://docs.adyen.com/api-explorer/capital/latest/get/grantOffers/(id)) instead.")
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GrantOffer { try await self.contract.grantOffers.get(grantOfferId: self.grantOfferId) }
}

public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct GrantOffers: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var grantOffers: Adyen.Configuration.Path.GrantOffers { .init(contract: contract) }
}

extension Adyen.Configuration.Path.GrantOffers {
    @available(*, deprecated, message: "Use the `/grantOffers` endpoint from the [Capital API](https://docs.adyen.com/api-explorer/capital/latest/get/grantOffers) instead.")
    public func list(accountHolderId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GrantOffers {
        try await self.contract.grantOffers.list(AdyenConfigurationContracts.API.GrantOffers.Request.ListQuery(accountHolderId: accountHolderId))
    }
}

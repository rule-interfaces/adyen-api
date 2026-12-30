public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct GrantOffers: Sendable {
        package let contract: AdyenCapitalContracts.API
    }
}

extension Adyen.Capital.Path {
    public var grantOffers: Adyen.Capital.Path.GrantOffers { .init(contract: contract) }
}

extension Adyen.Capital.Path.GrantOffers {
    public func list(accountHolderId: String) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantOffers {
        try await self.contract.grantOffers.list(AdyenCapitalContracts.API.GrantOffers.Request.ListQuery(accountHolderId: accountHolderId))
    }
}

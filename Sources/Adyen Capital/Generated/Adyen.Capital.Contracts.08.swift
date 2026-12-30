public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct DynamicOffers: Sendable {
        package let contract: AdyenCapitalContracts.API
    }
}

extension Adyen.Capital.Path {
    public var dynamicOffers: Adyen.Capital.Path.DynamicOffers { .init(contract: contract) }
}

extension Adyen.Capital.Path.DynamicOffers {
    public func list(
        accountHolderId: String,
        financingType: AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery.FinancingType? = nil
    ) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GetDynamicOffersResponse {
        try await self.contract.dynamicOffers.list(AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery(accountHolderId: accountHolderId, financingType: financingType))
    }
}

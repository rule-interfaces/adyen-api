public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct DynamicOffer: Sendable {
        package let contract: AdyenCapitalContracts.API
        package let id: String
    }
}

extension Adyen.Capital.Path {
    public func dynamicOffer(_ id: String) -> Adyen.Capital.Path.DynamicOffer { .init(contract: contract, id: id) }
}

extension Adyen.Capital.Path.DynamicOffer {
    public func calculate(amount: Adyen.Capital.Amount) async throws(Adyen.Capital.Failure) -> Adyen.Capital.CalculatedGrantOffer {
        try await self.contract.dynamicOffers.calculate(id: self.id, AdyenCapitalContracts.API.DynamicOffers.Request.Calculate(amount: amount))
    }

    public func grantOffer(amount: Adyen.Capital.Amount) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantOffer {
        try await self.contract.dynamicOffers.grantOffer(id: self.id, AdyenCapitalContracts.API.DynamicOffers.Request.GrantOffer(amount: amount))
    }
}

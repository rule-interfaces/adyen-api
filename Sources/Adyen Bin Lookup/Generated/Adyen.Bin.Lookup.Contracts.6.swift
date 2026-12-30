public import Adyen_Bin_Lookup_Types

extension Adyen.Bin.Lookup.Path {
    public struct GetCostEstimate: Sendable {
        package let contract: AdyenBinLookupContracts.API
    }
}

extension Adyen.Bin.Lookup.Path {
    public var getCostEstimate: Adyen.Bin.Lookup.Path.GetCostEstimate { .init(contract: contract) }
}

extension Adyen.Bin.Lookup.Path.GetCostEstimate {
    public func callAsFunction(
        amount: Adyen.Bin.Lookup.Amount,
        merchantAccount: String,
        assumptions: Adyen.Bin.Lookup.CostEstimateAssumptions? = nil,
        cardNumber: String? = nil,
        encryptedCardNumber: String? = nil,
        merchantDetails: Adyen.Bin.Lookup.MerchantDetails? = nil,
        recurring: Adyen.Bin.Lookup.Recurring? = nil,
        selectedRecurringDetailReference: String? = nil,
        shopperInteraction: AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperReference: String? = nil
    ) async throws(Adyen.Bin.Lookup.Failure) -> Adyen.Bin.Lookup.CostEstimateResponse {
        try await self.contract.getCostEstimate(
            AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction(
                amount: amount,
                merchantAccount: merchantAccount,
                assumptions: assumptions,
                cardNumber: cardNumber,
                encryptedCardNumber: encryptedCardNumber,
                merchantDetails: merchantDetails,
                recurring: recurring,
                selectedRecurringDetailReference: selectedRecurringDetailReference,
                shopperInteraction: shopperInteraction,
                shopperReference: shopperReference
            )
        )
    }
}

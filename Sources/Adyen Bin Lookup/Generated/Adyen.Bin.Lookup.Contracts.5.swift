public import Adyen_Bin_Lookup_Types

extension Adyen.Bin.Lookup.Path {
    public struct Get3dsAvailability: Sendable {
        package let contract: AdyenBinLookupContracts.API
    }
}

extension Adyen.Bin.Lookup.Path {
    public var get3dsAvailability: Adyen.Bin.Lookup.Path.Get3dsAvailability { .init(contract: contract) }
}

extension Adyen.Bin.Lookup.Path.Get3dsAvailability {
    public func callAsFunction(
        merchantAccount: String,
        additionalData: [String: String]? = nil,
        brands: [String]? = nil,
        cardNumber: String? = nil,
        recurringDetailReference: String? = nil,
        shopperReference: String? = nil
    ) async throws(Adyen.Bin.Lookup.Failure) -> Adyen.Bin.Lookup.ThreeDSAvailabilityResponse {
        try await self.contract.get3dsAvailability(
            AdyenBinLookupContracts.API.Get3dsAvailability.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                additionalData: additionalData,
                brands: brands,
                cardNumber: cardNumber,
                recurringDetailReference: recurringDetailReference,
                shopperReference: shopperReference
            )
        )
    }
}

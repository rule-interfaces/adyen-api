import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var brands: [Adyen.Checkout.CardBrandDetails]?
        @Named("fundingSource")
        public var fundingSource: String?
        @Named("isCardCommercial")
        public var isCardCommercial: Bool?
        @Named("issuingCountryCode")
        public var issuingCountryCode: String?

        public init(brands: [Adyen.Checkout.CardBrandDetails]? = nil, fundingSource: String? = nil, isCardCommercial: Bool? = nil, issuingCountryCode: String? = nil) {
            self.brands = brands
            self.fundingSource = fundingSource
            self.isCardCommercial = isCardCommercial
            self.issuingCountryCode = issuingCountryCode
        }
    }
}

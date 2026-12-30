import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizedShopperTaxIdentification: Hashable, Sendable, JSON.Coded {
        @Named("verifiedShopperTaxIdentificationToken")
        public var verifiedShopperTaxIdentificationToken: String

        public init(verifiedShopperTaxIdentificationToken: String) {
            self.verifiedShopperTaxIdentificationToken = verifiedShopperTaxIdentificationToken
        }
    }
}

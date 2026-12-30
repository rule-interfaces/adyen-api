import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifiedShopperTaxIdentification: Hashable, Sendable, JSON.Coded {
        @Named("maskedName")
        public var maskedName: String?
        @Named("taxCountryCode")
        public var taxCountryCode: String?
        @Named("taxIdentificationType")
        public var taxIdentificationType: String?

        public init(maskedName: String? = nil, taxCountryCode: String? = nil, taxIdentificationType: String? = nil) {
            self.maskedName = maskedName
            self.taxCountryCode = taxCountryCode
            self.taxIdentificationType = taxIdentificationType
        }
    }
}

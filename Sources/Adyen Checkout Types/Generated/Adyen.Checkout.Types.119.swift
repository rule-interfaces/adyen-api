import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopperTaxInfo: Hashable, Sendable, JSON.Coded {
        @Named("taxCountryCode")
        public var taxCountryCode: String
        @Named("taxIdentificationNumber")
        public var taxIdentificationNumber: String

        public init(taxCountryCode: String, taxIdentificationNumber: String) {
            self.taxCountryCode = taxCountryCode
            self.taxIdentificationNumber = taxIdentificationNumber
        }
    }
}

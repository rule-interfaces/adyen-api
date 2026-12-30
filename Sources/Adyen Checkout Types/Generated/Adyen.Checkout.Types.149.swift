import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopperTaxIdentification: Hashable, Sendable, JSON.Coded {
        @Named("taxCountryCode")
        public var taxCountryCode: String
        @Named("taxIdentificationNumber")
        public var taxIdentificationNumber: String
        @Named("taxIdentificationType")
        public let taxIdentificationType: Adyen.Checkout.ShopperTaxIdentification.TaxIdentificationType

        public init(taxCountryCode: String, taxIdentificationNumber: String) {
            self.taxCountryCode = taxCountryCode
            self.taxIdentificationNumber = taxIdentificationNumber
            self.taxIdentificationType = .pan
        }

        private init(taxCountryCode: String, taxIdentificationNumber: String, taxIdentificationType: Adyen.Checkout.ShopperTaxIdentification.TaxIdentificationType) {
            self.taxCountryCode = taxCountryCode
            self.taxIdentificationNumber = taxIdentificationNumber
            self.taxIdentificationType = taxIdentificationType
        }
    }
}

extension Adyen.Checkout.ShopperTaxIdentification.TaxIdentificationType {
    public var description: String { rawValue }
}

extension Adyen.Checkout.ShopperTaxIdentification {
    public enum TaxIdentificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pan = "PAN"
    }
}

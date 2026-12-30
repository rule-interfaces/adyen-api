import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizedTaxCalculation: Hashable, Sendable, JSON.Coded {
        @Named("taxCalculationToken")
        public var taxCalculationToken: String
        @Named("taxCountryCode")
        public let taxCountryCode: Adyen.Checkout.TokenizedTaxCalculation.TaxCountryCode

        public init(taxCalculationToken: String) {
            self.taxCalculationToken = taxCalculationToken
            self.taxCountryCode = .`in`
        }

        private init(taxCalculationToken: String, taxCountryCode: Adyen.Checkout.TokenizedTaxCalculation.TaxCountryCode) {
            self.taxCalculationToken = taxCalculationToken
            self.taxCountryCode = taxCountryCode
        }
    }
}

extension Adyen.Checkout.TokenizedTaxCalculation.TaxCountryCode {
    public var description: String { rawValue }
}

extension Adyen.Checkout.TokenizedTaxCalculation {
    public enum TaxCountryCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `in` = "IN"
    }
}

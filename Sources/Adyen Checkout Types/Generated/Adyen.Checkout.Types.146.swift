import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculateTaxResponse: Hashable, Sendable, JSON.Coded {
        @Named("taxCalculation")
        public var taxCalculation: Adyen.Checkout.TaxCalculation?
        @Named("taxCalculationReference")
        public var taxCalculationReference: String?
        @Named("taxCalculationToken")
        public var taxCalculationToken: String?

        public init(taxCalculation: Adyen.Checkout.TaxCalculation? = nil, taxCalculationReference: String? = nil, taxCalculationToken: String? = nil) {
            self.taxCalculation = taxCalculation
            self.taxCalculationReference = taxCalculationReference
            self.taxCalculationToken = taxCalculationToken
        }
    }
}

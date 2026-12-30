import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCalculation: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("taxCalculationContext")
        public var taxCalculationContext: Adyen.Checkout.TaxCalculationContext?
        @Named("taxCalculations")
        public var taxCalculations: [Adyen.Checkout.TaxCalculationComponent]?
        @Named("taxableAmount")
        public var taxableAmount: Adyen.Checkout.TaxAmount?
        @Named("totalAmount")
        public var totalAmount: Adyen.Checkout.TaxAmount?
        @Named("totalTaxAmount")
        public var totalTaxAmount: Adyen.Checkout.TaxAmount?

        public init(
            merchantAccount: String? = nil,
            taxCalculationContext: Adyen.Checkout.TaxCalculationContext? = nil,
            taxCalculations: [Adyen.Checkout.TaxCalculationComponent]? = nil,
            taxableAmount: Adyen.Checkout.TaxAmount? = nil,
            totalAmount: Adyen.Checkout.TaxAmount? = nil,
            totalTaxAmount: Adyen.Checkout.TaxAmount? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.taxCalculationContext = taxCalculationContext
            self.taxCalculations = taxCalculations
            self.taxableAmount = taxableAmount
            self.totalAmount = totalAmount
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrTaxCalculation: Hashable, Sendable, JSON.Coded {
        @Named("taxAmounts")
        public var taxAmounts: [Adyen.Checkout.TaxAmountEntry]
        @Named("taxCountryCode")
        public let taxCountryCode: Adyen.Checkout.BrTaxCalculation.TaxCountryCode
        @Named("fiscalDocument")
        public var fiscalDocument: Adyen.Checkout.FiscalDocument?

        public init(taxAmounts: [Adyen.Checkout.TaxAmountEntry], fiscalDocument: Adyen.Checkout.FiscalDocument? = nil) {
            self.taxAmounts = taxAmounts
            self.fiscalDocument = fiscalDocument
            self.taxCountryCode = .br
        }

        private init(taxAmounts: [Adyen.Checkout.TaxAmountEntry], taxCountryCode: Adyen.Checkout.BrTaxCalculation.TaxCountryCode, fiscalDocument: Adyen.Checkout.FiscalDocument?) {
            self.taxAmounts = taxAmounts
            self.taxCountryCode = taxCountryCode
            self.fiscalDocument = fiscalDocument
        }
    }
}

extension Adyen.Checkout.BrTaxCalculation.TaxCountryCode {
    public var description: String { rawValue }
}

extension Adyen.Checkout.BrTaxCalculation {
    public enum TaxCountryCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case br = "BR"
    }
}

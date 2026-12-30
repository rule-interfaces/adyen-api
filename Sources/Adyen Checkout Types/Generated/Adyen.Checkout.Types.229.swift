import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCalculationComponent: Hashable, Sendable, JSON.Coded {
        @Named("taxAmount")
        public var taxAmount: Adyen.Checkout.TaxAmount?
        public var type: String?

        public init(taxAmount: Adyen.Checkout.TaxAmount? = nil, type: String? = nil) {
            self.taxAmount = taxAmount
            self.type = type
        }
    }
}

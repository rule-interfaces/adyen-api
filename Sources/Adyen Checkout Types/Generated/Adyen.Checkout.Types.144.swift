import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCalculationContext: Hashable, Sendable, JSON.Coded {
        @Named("calculationType")
        public let calculationType: Adyen.Checkout.TaxCalculationContext.CalculationType
        public var lrs: Adyen.Checkout.LrsContext
        @Named("taxCountryCode")
        public var taxCountryCode: String

        public init(lrs: Adyen.Checkout.LrsContext, taxCountryCode: String) {
            self.lrs = lrs
            self.taxCountryCode = taxCountryCode
            self.calculationType = .lrsTcs
        }

        private init(calculationType: Adyen.Checkout.TaxCalculationContext.CalculationType, lrs: Adyen.Checkout.LrsContext, taxCountryCode: String) {
            self.calculationType = calculationType
            self.lrs = lrs
            self.taxCountryCode = taxCountryCode
        }
    }
}

extension Adyen.Checkout.TaxCalculationContext.CalculationType {
    public var description: String { rawValue }
}

extension Adyen.Checkout.TaxCalculationContext {
    public enum CalculationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lrsTcs
    }
}

public import Adyen_Checkout_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenCheckoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CalculateTax: CalculateTax.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenCheckoutContracts.API.CalculateTax.RequestValues.CallAsFunction) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CalculateTaxResponse
        }
    }
}

extension AdyenCheckoutContracts.API.CalculateTax: HTTP.Interface {}

extension AdyenCheckoutContracts.API.CalculateTax.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/calculateTax"
        HTTP.Body.json(AdyenCheckoutContracts.API.CalculateTax.RequestValues.CallAsFunction.self)
    }
}

extension AdyenCheckoutContracts.API.CalculateTax {
    public enum RequestValues {}
}

extension AdyenCheckoutContracts.API.CalculateTax.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("taxCalculationContext")
        public var taxCalculationContext: Adyen.Checkout.TaxCalculationContext
        @Named("taxableAmount")
        public var taxableAmount: Adyen.Checkout.TaxableAmount

        public init(merchantAccount: String, taxCalculationContext: Adyen.Checkout.TaxCalculationContext, taxableAmount: Adyen.Checkout.TaxableAmount) {
            self.merchantAccount = merchantAccount
            self.taxCalculationContext = taxCalculationContext
            self.taxableAmount = taxableAmount
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodsResponse: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethods")
        public var paymentMethods: [Adyen.Checkout.PaymentMethod]?
        @Named("storedPaymentMethods")
        public var storedPaymentMethods: [Adyen.Checkout.StoredPaymentMethod]?

        public init(paymentMethods: [Adyen.Checkout.PaymentMethod]? = nil, storedPaymentMethods: [Adyen.Checkout.StoredPaymentMethod]? = nil) {
            self.paymentMethods = paymentMethods
            self.storedPaymentMethods = storedPaymentMethods
        }
    }
}

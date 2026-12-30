import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutAwaitAction: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutAwaitAction.TypeValue
        @Named("paymentData")
        public var paymentData: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        public var url: String?

        public init(paymentData: String? = nil, paymentMethodType: String? = nil, url: String? = nil) {
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.url = url
            self.type = .await
        }

        private init(type: Adyen.Checkout.CheckoutAwaitAction.TypeValue, paymentData: String?, paymentMethodType: String?, url: String?) {
            self.type = type
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutAwaitAction.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutAwaitAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case await
    }
}

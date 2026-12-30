import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutRedirectAction: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutRedirectAction.TypeValue
        public var data: [String: String]?
        public var method: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        public var url: String?

        public init(data: [String: String]? = nil, method: String? = nil, paymentMethodType: String? = nil, url: String? = nil) {
            self.data = data
            self.method = method
            self.paymentMethodType = paymentMethodType
            self.url = url
            self.type = .redirect
        }

        private init(type: Adyen.Checkout.CheckoutRedirectAction.TypeValue, data: [String: String]?, method: String?, paymentMethodType: String?, url: String?) {
            self.type = type
            self.data = data
            self.method = method
            self.paymentMethodType = paymentMethodType
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutRedirectAction.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutRedirectAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redirect
    }
}

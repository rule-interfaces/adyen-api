import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutNativeRedirectAction: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutNativeRedirectAction.TypeValue
        public var data: [String: String]?
        public var method: String?
        @Named("nativeRedirectData")
        public var nativeRedirectData: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        public var url: String?

        public init(data: [String: String]? = nil, method: String? = nil, nativeRedirectData: String? = nil, paymentMethodType: String? = nil, url: String? = nil) {
            self.data = data
            self.method = method
            self.nativeRedirectData = nativeRedirectData
            self.paymentMethodType = paymentMethodType
            self.url = url
            self.type = .nativeRedirect
        }

        private init(type: Adyen.Checkout.CheckoutNativeRedirectAction.TypeValue, data: [String: String]?, method: String?, nativeRedirectData: String?, paymentMethodType: String?, url: String?) {
            self.type = type
            self.data = data
            self.method = method
            self.nativeRedirectData = nativeRedirectData
            self.paymentMethodType = paymentMethodType
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutNativeRedirectAction.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutNativeRedirectAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nativeRedirect
    }
}

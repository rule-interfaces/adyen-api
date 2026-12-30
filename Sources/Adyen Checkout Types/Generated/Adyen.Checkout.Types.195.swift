import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutQrCodeAction: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutQrCodeAction.TypeValue
        @Named("expiresAt")
        public var expiresAt: String?
        @Named("paymentData")
        public var paymentData: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        @Named("qrCodeData")
        public var qrCodeData: String?
        public var url: String?

        public init(expiresAt: String? = nil, paymentData: String? = nil, paymentMethodType: String? = nil, qrCodeData: String? = nil, url: String? = nil) {
            self.expiresAt = expiresAt
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.qrCodeData = qrCodeData
            self.url = url
            self.type = .qrCode
        }

        private init(type: Adyen.Checkout.CheckoutQrCodeAction.TypeValue, expiresAt: String?, paymentData: String?, paymentMethodType: String?, qrCodeData: String?, url: String?) {
            self.type = type
            self.expiresAt = expiresAt
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.qrCodeData = qrCodeData
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutQrCodeAction.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutQrCodeAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case qrCode
    }
}

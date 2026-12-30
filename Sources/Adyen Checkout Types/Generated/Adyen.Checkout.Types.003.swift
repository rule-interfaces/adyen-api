import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandalonePaymentCancelResponse: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentReference")
        public var paymentReference: String
        @Named("pspReference")
        public var pspReference: String
        public let status: Adyen.Checkout.StandalonePaymentCancelResponse.Status
        public var reference: String?

        public init(merchantAccount: String, paymentReference: String, pspReference: String, reference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.paymentReference = paymentReference
            self.pspReference = pspReference
            self.reference = reference
            self.status = .received
        }

        private init(merchantAccount: String, paymentReference: String, pspReference: String, status: Adyen.Checkout.StandalonePaymentCancelResponse.Status, reference: String?) {
            self.merchantAccount = merchantAccount
            self.paymentReference = paymentReference
            self.pspReference = pspReference
            self.status = status
            self.reference = reference
        }
    }
}

extension Adyen.Checkout.StandalonePaymentCancelResponse.Status {
    public var description: String { rawValue }
}

extension Adyen.Checkout.StandalonePaymentCancelResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case received
    }
}

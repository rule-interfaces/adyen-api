import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentReversalResponse: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentPspReference")
        public var paymentPspReference: String
        @Named("pspReference")
        public var pspReference: String
        public let status: Adyen.Checkout.PaymentReversalResponse.Status
        public var reference: String?

        public init(merchantAccount: String, paymentPspReference: String, pspReference: String, reference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.paymentPspReference = paymentPspReference
            self.pspReference = pspReference
            self.reference = reference
            self.status = .received
        }

        private init(merchantAccount: String, paymentPspReference: String, pspReference: String, status: Adyen.Checkout.PaymentReversalResponse.Status, reference: String?) {
            self.merchantAccount = merchantAccount
            self.paymentPspReference = paymentPspReference
            self.pspReference = pspReference
            self.status = status
            self.reference = reference
        }
    }
}

extension Adyen.Checkout.PaymentReversalResponse.Status {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PaymentReversalResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case received
    }
}

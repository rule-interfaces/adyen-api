import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutForwardResponse: Hashable, Sendable, JSON.Coded {
        public var response: Adyen.Checkout.CheckoutForwardResponseFromUrl
        @Named("accountUpdate")
        public var accountUpdate: Adyen.Checkout.CheckoutForwardAccountUpdateResult?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("networkToken")
        public var networkToken: Adyen.Checkout.CheckoutForwardNetworkTokenResult?
        @Named("pspReference")
        public var pspReference: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            response: Adyen.Checkout.CheckoutForwardResponseFromUrl,
            accountUpdate: Adyen.Checkout.CheckoutForwardAccountUpdateResult? = nil,
            merchantReference: String? = nil,
            networkToken: Adyen.Checkout.CheckoutForwardNetworkTokenResult? = nil,
            pspReference: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.response = response
            self.accountUpdate = accountUpdate
            self.merchantReference = merchantReference
            self.networkToken = networkToken
            self.pspReference = pspReference
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

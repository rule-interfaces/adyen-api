import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStoredPaymentMethodsResponse: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("storedPaymentMethods")
        public var storedPaymentMethods: [Adyen.Checkout.StoredPaymentMethodResource]?

        public init(merchantAccount: String? = nil, shopperReference: String? = nil, storedPaymentMethods: [Adyen.Checkout.StoredPaymentMethodResource]? = nil) {
            self.merchantAccount = merchantAccount
            self.shopperReference = shopperReference
            self.storedPaymentMethods = storedPaymentMethods
        }
    }
}

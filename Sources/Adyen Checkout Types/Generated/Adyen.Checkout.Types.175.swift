import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String
        public var amount: Adyen.Checkout.Amount?
        @Named("expiresAt")
        public var expiresAt: String?
        @Named("orderData")
        public var orderData: String?
        public var reference: String?
        @Named("remainingAmount")
        public var remainingAmount: Adyen.Checkout.Amount?

        public init(
            pspReference: String,
            amount: Adyen.Checkout.Amount? = nil,
            expiresAt: String? = nil,
            orderData: String? = nil,
            reference: String? = nil,
            remainingAmount: Adyen.Checkout.Amount? = nil
        ) {
            self.pspReference = pspReference
            self.amount = amount
            self.expiresAt = expiresAt
            self.orderData = orderData
            self.reference = reference
            self.remainingAmount = remainingAmount
        }
    }
}

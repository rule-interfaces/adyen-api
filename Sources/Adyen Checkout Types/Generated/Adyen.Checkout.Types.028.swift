import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptedOrderData: Hashable, Sendable, JSON.Coded {
        @Named("orderData")
        public var orderData: String
        @Named("pspReference")
        public var pspReference: String

        public init(orderData: String, pspReference: String) {
            self.orderData = orderData
            self.pspReference = pspReference
        }
    }
}

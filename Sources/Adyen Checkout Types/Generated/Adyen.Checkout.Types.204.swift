import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayToPaymentMethod: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("shopperReference")
        public var shopperReference: String?

        public init(type: String, shopperReference: String? = nil) {
            self.type = type
            self.shopperReference = shopperReference
        }
    }
}

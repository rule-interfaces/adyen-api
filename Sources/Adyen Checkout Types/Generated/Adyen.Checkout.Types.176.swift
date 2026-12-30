public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsePaymentMethod: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        public var type: String?

        public init(brand: String? = nil, type: String? = nil) {
            self.brand = brand
            self.type = type
        }
    }
}

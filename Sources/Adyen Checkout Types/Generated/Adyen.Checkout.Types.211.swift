import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodGroup: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("paymentMethodData")
        public var paymentMethodData: String?
        public var type: String?

        public init(name: String? = nil, paymentMethodData: String? = nil, type: String? = nil) {
            self.name = name
            self.paymentMethodData = paymentMethodData
            self.type = type
        }
    }
}

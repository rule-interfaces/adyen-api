public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentValidationsResponse: Hashable, Sendable, JSON.Coded {
        public var name: Adyen.Checkout.PaymentValidationsNameResponse?

        public init(name: Adyen.Checkout.PaymentValidationsNameResponse? = nil) {
            self.name = name
        }
    }
}

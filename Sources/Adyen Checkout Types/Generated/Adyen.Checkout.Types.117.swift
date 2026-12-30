public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentValidations: Hashable, Sendable, JSON.Coded {
        public var name: Adyen.Checkout.PaymentValidationsNameRequest?

        public init(name: Adyen.Checkout.PaymentValidationsNameRequest? = nil) {
            self.name = name
        }
    }
}

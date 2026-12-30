public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxTotal: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount?

        public init(amount: Adyen.Checkout.Amount? = nil) {
            self.amount = amount
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantLimit: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Capital.Amount?

        public init(amount: Adyen.Capital.Amount? = nil) {
            self.amount = amount
        }
    }
}

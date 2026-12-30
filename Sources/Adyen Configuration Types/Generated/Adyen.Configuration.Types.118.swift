public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fee: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Configuration.Amount

        public init(amount: Adyen.Configuration.Amount) {
            self.amount = amount
        }
    }
}

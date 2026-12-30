public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amounts: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var values: [Int64]

        public init(currency: String, values: [Int64]) {
            self.currency = currency
            self.values = values
        }
    }
}

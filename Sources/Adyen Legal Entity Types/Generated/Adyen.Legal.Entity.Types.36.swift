public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var value: Int64?

        public init(currency: String? = nil, value: Int64? = nil) {
            self.currency = currency
            self.value = value
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountUpdate: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var value: Int64?

        public init(currency: String? = nil, value: Int64? = nil) {
            self.currency = currency
            self.value = value
        }
    }
}

public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalProductPrice: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var value: JSON.Decimal?

        public init(currency: String? = nil, value: JSON.Decimal? = nil) {
            self.currency = currency
            self.value = value
        }
    }
}

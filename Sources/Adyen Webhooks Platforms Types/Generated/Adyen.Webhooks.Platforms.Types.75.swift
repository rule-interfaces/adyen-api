public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitAmount: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var currency: String?

        public init(value: Int64, currency: String? = nil) {
            self.value = value
            self.currency = currency
        }
    }
}

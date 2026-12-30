import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String
        public var amount: Int32?
        @Named("maxAmount")
        public var maxAmount: Int32?
        public var percentage: JSON.Decimal?

        public init(currencyCode: String, amount: Int32? = nil, maxAmount: Int32? = nil, percentage: JSON.Decimal? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.maxAmount = maxAmount
            self.percentage = percentage
        }
    }
}

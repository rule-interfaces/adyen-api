public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapitalBalance: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var fee: Int64
        public var principal: Int64
        public var total: Int64

        public init(currency: String, fee: Int64, principal: Int64, total: Int64) {
            self.currency = currency
            self.fee = fee
            self.principal = principal
            self.total = total
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balances: Hashable, Sendable, JSON.Coded {
        public var available: Int64?
        public var balance: Int64?
        public var pending: Int64?
        public var reserved: Int64?

        public init(available: Int64? = nil, balance: Int64? = nil, pending: Int64? = nil, reserved: Int64? = nil) {
            self.available = available
            self.balance = balance
            self.pending = pending
            self.reserved = reserved
        }
    }
}

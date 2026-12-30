public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceMutation: Hashable, Sendable, JSON.Coded {
        public var balance: Int64?
        public var currency: String?
        public var received: Int64?
        public var reserved: Int64?

        public init(balance: Int64? = nil, currency: String? = nil, received: Int64? = nil, reserved: Int64? = nil) {
            self.balance = balance
            self.currency = currency
            self.received = received
            self.reserved = reserved
        }
    }
}

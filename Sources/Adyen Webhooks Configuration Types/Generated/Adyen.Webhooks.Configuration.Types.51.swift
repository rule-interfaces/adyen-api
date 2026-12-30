import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        public var available: Int64
        public var balance: Int64
        public var currency: String
        public var reserved: Int64
        public var pending: Int64?
        @Named("pendingAvailable")
        public var pendingAvailable: Int64?

        public init(available: Int64, balance: Int64, currency: String, reserved: Int64, pending: Int64? = nil, pendingAvailable: Int64? = nil) {
            self.available = available
            self.balance = balance
            self.currency = currency
            self.reserved = reserved
            self.pending = pending
            self.pendingAvailable = pendingAvailable
        }
    }
}

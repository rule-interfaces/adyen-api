import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailBalance: Hashable, Sendable, JSON.Coded {
        public var balance: [Adyen.Platforms.Fund.Amount]?
        @Named("onHoldBalance")
        public var onHoldBalance: [Adyen.Platforms.Fund.Amount]?
        @Named("pendingBalance")
        public var pendingBalance: [Adyen.Platforms.Fund.Amount]?

        public init(balance: [Adyen.Platforms.Fund.Amount]? = nil, onHoldBalance: [Adyen.Platforms.Fund.Amount]? = nil, pendingBalance: [Adyen.Platforms.Fund.Amount]? = nil) {
            self.balance = balance
            self.onHoldBalance = onHoldBalance
            self.pendingBalance = pendingBalance
        }
    }
}

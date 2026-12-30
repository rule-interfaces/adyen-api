import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedBalanceAccountsResponse: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccounts")
        public var balanceAccounts: [Adyen.Configuration.BalanceAccountBase]
        @Named("hasNext")
        public var hasNext: Bool
        @Named("hasPrevious")
        public var hasPrevious: Bool

        public init(balanceAccounts: [Adyen.Configuration.BalanceAccountBase], hasNext: Bool, hasPrevious: Bool) {
            self.balanceAccounts = balanceAccounts
            self.hasNext = hasNext
            self.hasPrevious = hasPrevious
        }
    }
}

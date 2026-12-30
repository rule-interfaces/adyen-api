import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedAccountHoldersResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountHolders")
        public var accountHolders: [Adyen.Configuration.AccountHolder]
        @Named("hasNext")
        public var hasNext: Bool
        @Named("hasPrevious")
        public var hasPrevious: Bool

        public init(accountHolders: [Adyen.Configuration.AccountHolder], hasNext: Bool, hasPrevious: Bool) {
            self.accountHolders = accountHolders
            self.hasNext = hasNext
            self.hasPrevious = hasPrevious
        }
    }
}

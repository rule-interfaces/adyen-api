import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTransactionList: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("hasNextPage")
        public var hasNextPage: Bool?
        public var transactions: [Adyen.Platforms.Fund.Transaction]?

        public init(accountCode: String? = nil, hasNextPage: Bool? = nil, transactions: [Adyen.Platforms.Fund.Transaction]? = nil) {
            self.accountCode = accountCode
            self.hasNextPage = hasNextPage
            self.transactions = transactions
        }
    }
}

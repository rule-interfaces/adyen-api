import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionListForAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String
        public var page: Int32

        public init(accountCode: String, page: Int32) {
            self.accountCode = accountCode
            self.page = page
        }
    }
}

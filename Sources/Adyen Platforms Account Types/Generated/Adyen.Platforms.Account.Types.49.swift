import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigratedAccounts: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("balanceAccountId")
        public var balanceAccountId: String?

        public init(accountCode: String? = nil, balanceAccountId: String? = nil) {
            self.accountCode = accountCode
            self.balanceAccountId = balanceAccountId
        }
    }
}

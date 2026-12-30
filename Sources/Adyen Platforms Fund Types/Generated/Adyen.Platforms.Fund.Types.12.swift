import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDetailBalance: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("detailBalance")
        public var detailBalance: Adyen.Platforms.Fund.DetailBalance?

        public init(accountCode: String? = nil, detailBalance: Adyen.Platforms.Fund.DetailBalance? = nil) {
            self.accountCode = accountCode
            self.detailBalance = detailBalance
        }
    }
}

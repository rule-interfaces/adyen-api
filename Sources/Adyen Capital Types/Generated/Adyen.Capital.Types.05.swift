import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantAccount: Hashable, Sendable, JSON.Coded {
        public var balances: [Adyen.Capital.Balance]?
        @Named("fundingBalanceAccountId")
        public var fundingBalanceAccountId: String?
        public var id: String?
        public var limits: [Adyen.Capital.GrantLimit]?

        public init(balances: [Adyen.Capital.Balance]? = nil, fundingBalanceAccountId: String? = nil, id: String? = nil, limits: [Adyen.Capital.GrantLimit]? = nil) {
            self.balances = balances
            self.fundingBalanceAccountId = fundingBalanceAccountId
            self.id = id
            self.limits = limits
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapitalGrantAccount: Hashable, Sendable, JSON.Coded {
        public var balances: [Adyen.Configuration.CapitalBalance]?
        @Named("fundingBalanceAccountId")
        public var fundingBalanceAccountId: String?
        public var id: String?
        public var limits: [Adyen.Configuration.GrantLimit]?

        public init(balances: [Adyen.Configuration.CapitalBalance]? = nil, fundingBalanceAccountId: String? = nil, id: String? = nil, limits: [Adyen.Configuration.GrantLimit]? = nil) {
            self.balances = balances
            self.fundingBalanceAccountId = fundingBalanceAccountId
            self.id = id
            self.limits = limits
        }
    }
}

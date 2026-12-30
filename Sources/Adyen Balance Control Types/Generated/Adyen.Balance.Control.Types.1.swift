import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Balance.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyBalances: Hashable, Sendable, JSON.Coded {
        @Named("merchantBalancesOverview")
        public var merchantBalancesOverview: [Adyen.Balance.Control.MerchantBalance]?

        public init(merchantBalancesOverview: [Adyen.Balance.Control.MerchantBalance]? = nil) {
            self.merchantBalancesOverview = merchantBalancesOverview
        }
    }
}

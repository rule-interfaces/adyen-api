import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAccountConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountPayoutSchedules")
        public var balanceAccountPayoutSchedules: [Adyen.Configuration.BalanceAccountConfiguration]
        public var link: Adyen.Configuration.Link

        public init(balanceAccountPayoutSchedules: [Adyen.Configuration.BalanceAccountConfiguration], link: Adyen.Configuration.Link) {
            self.balanceAccountPayoutSchedules = balanceAccountPayoutSchedules
            self.link = link
        }
    }
}

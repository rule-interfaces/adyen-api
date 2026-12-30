import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAccountNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Configuration.BalanceAccount?
        @Named("balancePlatform")
        public var balancePlatform: String?

        public init(balanceAccount: Adyen.Webhooks.Configuration.BalanceAccount? = nil, balancePlatform: String? = nil) {
            self.balanceAccount = balanceAccount
            self.balancePlatform = balancePlatform
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Configuration.AccountHolder?
        @Named("balancePlatform")
        public var balancePlatform: String?

        public init(accountHolder: Adyen.Webhooks.Configuration.AccountHolder? = nil, balancePlatform: String? = nil) {
            self.accountHolder = accountHolder
            self.balancePlatform = balancePlatform
        }
    }
}

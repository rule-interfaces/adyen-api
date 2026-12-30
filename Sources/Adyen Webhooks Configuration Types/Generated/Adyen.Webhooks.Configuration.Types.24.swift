import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SweepConfigurationNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var sweep: Adyen.Webhooks.Configuration.SweepConfigurationV2?

        public init(accountId: String? = nil, balancePlatform: String? = nil, sweep: Adyen.Webhooks.Configuration.SweepConfigurationV2? = nil) {
            self.accountId = accountId
            self.balancePlatform = balancePlatform
            self.sweep = sweep
        }
    }
}

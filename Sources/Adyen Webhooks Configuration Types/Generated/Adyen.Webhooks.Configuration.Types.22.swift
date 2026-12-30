import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPayoutAutoApplicationWebhookData: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("balancePlatformPayoutScheduleId")
        public var balancePlatformPayoutScheduleId: String?
        public var reason: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(balanceAccountId: String? = nil, balancePlatform: String? = nil, balancePlatformPayoutScheduleId: String? = nil, reason: String? = nil, transferInstrumentId: String? = nil) {
            self.balanceAccountId = balanceAccountId
            self.balancePlatform = balancePlatform
            self.balancePlatformPayoutScheduleId = balancePlatformPayoutScheduleId
            self.reason = reason
            self.transferInstrumentId = transferInstrumentId
        }
    }
}

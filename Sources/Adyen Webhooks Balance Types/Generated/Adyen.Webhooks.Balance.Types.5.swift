public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String
        public var balances: Adyen.Webhooks.Balance.Balances
        public var currency: String
        @Named("settingIds")
        public var settingIds: [String]
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?

        public init(
            balanceAccountId: String,
            balances: Adyen.Webhooks.Balance.Balances,
            currency: String,
            settingIds: [String],
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.balances = balances
            self.currency = currency
            self.settingIds = settingIds
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.id = id
        }
    }
}

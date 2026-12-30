public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompensateNegativeBalanceNotificationRecord: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        public var amount: Adyen.Webhooks.Platforms.Amount?
        @Named("transferDate")
        public var transferDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(accountCode: String? = nil, amount: Adyen.Webhooks.Platforms.Amount? = nil, transferDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.accountCode = accountCode
            self.amount = amount
            self.transferDate = transferDate
        }
    }
}

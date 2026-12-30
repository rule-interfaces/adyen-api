public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Negative.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeBalanceCompensationWarningNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Negative.Balance.ResourceReference?
        public var amount: Adyen.Webhooks.Negative.Balance.Amount?
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("liableBalanceAccountId")
        public var liableBalanceAccountId: String?
        @Named("negativeBalanceSince")
        public var negativeBalanceSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledCompensationAt")
        public var scheduledCompensationAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountHolder: Adyen.Webhooks.Negative.Balance.ResourceReference? = nil,
            amount: Adyen.Webhooks.Negative.Balance.Amount? = nil,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            liableBalanceAccountId: String? = nil,
            negativeBalanceSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledCompensationAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountHolder = accountHolder
            self.amount = amount
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.id = id
            self.liableBalanceAccountId = liableBalanceAccountId
            self.negativeBalanceSince = negativeBalanceSince
            self.scheduledCompensationAt = scheduledCompensationAt
        }
    }
}

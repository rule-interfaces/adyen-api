public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Managed.Risk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReleaseBlockedBalanceNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Managed.Risk.ResourceReference
        public var amount: Adyen.Webhooks.Managed.Risk.Amount
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Managed.Risk.ResourceReference
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("batchReference")
        public var batchReference: String?
        @Named("blockedBalanceAfter")
        public var blockedBalanceAfter: Adyen.Webhooks.Managed.Risk.Amount?
        @Named("blockedBalanceBefore")
        public var blockedBalanceBefore: Adyen.Webhooks.Managed.Risk.Amount?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("valueDate")
        public var valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountHolder: Adyen.Webhooks.Managed.Risk.ResourceReference,
            amount: Adyen.Webhooks.Managed.Risk.Amount,
            balanceAccount: Adyen.Webhooks.Managed.Risk.ResourceReference,
            balancePlatform: String? = nil,
            batchReference: String? = nil,
            blockedBalanceAfter: Adyen.Webhooks.Managed.Risk.Amount? = nil,
            blockedBalanceBefore: Adyen.Webhooks.Managed.Risk.Amount? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountHolder = accountHolder
            self.amount = amount
            self.balanceAccount = balanceAccount
            self.balancePlatform = balancePlatform
            self.batchReference = batchReference
            self.blockedBalanceAfter = blockedBalanceAfter
            self.blockedBalanceBefore = blockedBalanceBefore
            self.creationDate = creationDate
            self.id = id
            self.valueDate = valueDate
        }
    }
}

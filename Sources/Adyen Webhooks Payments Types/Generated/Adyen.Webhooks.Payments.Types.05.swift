public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingTransferNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Payments.ResourceReference?
        public var amount: Adyen.Webhooks.Payments.Amount?
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Payments.ResourceReference?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var counterparty: Adyen.Webhooks.Payments.Counterparty?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var modification: Adyen.Webhooks.Payments.NotificationModificationData?
        @Named("originalAmount")
        public var originalAmount: Adyen.Webhooks.Payments.Amount?
        @Named("paymentId")
        public var paymentId: String?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Webhooks.Payments.ResourceReference?
        @Named("platformPayment")
        public var platformPayment: Adyen.Webhooks.Payments.PlatformPayment?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var status: String?
        @Named("threeDSecure")
        public var threeDSecure: Adyen.Webhooks.Payments.ThreeDSecure?
        @Named("valueDate")
        public var valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            accountHolder: Adyen.Webhooks.Payments.ResourceReference? = nil,
            amount: Adyen.Webhooks.Payments.Amount? = nil,
            balanceAccount: Adyen.Webhooks.Payments.ResourceReference? = nil,
            balancePlatform: String? = nil,
            counterparty: Adyen.Webhooks.Payments.Counterparty? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            modification: Adyen.Webhooks.Payments.NotificationModificationData? = nil,
            originalAmount: Adyen.Webhooks.Payments.Amount? = nil,
            paymentId: String? = nil,
            paymentInstrument: Adyen.Webhooks.Payments.ResourceReference? = nil,
            platformPayment: Adyen.Webhooks.Payments.PlatformPayment? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            status: String? = nil,
            threeDSecure: Adyen.Webhooks.Payments.ThreeDSecure? = nil,
            valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountHolder = accountHolder
            self.amount = amount
            self.balanceAccount = balanceAccount
            self.balancePlatform = balancePlatform
            self.counterparty = counterparty
            self.creationDate = creationDate
            self.description = description
            self.id = id
            self.modification = modification
            self.originalAmount = originalAmount
            self.paymentId = paymentId
            self.paymentInstrument = paymentInstrument
            self.platformPayment = platformPayment
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.status = status
            self.threeDSecure = threeDSecure
            self.valueDate = valueDate
        }
    }
}

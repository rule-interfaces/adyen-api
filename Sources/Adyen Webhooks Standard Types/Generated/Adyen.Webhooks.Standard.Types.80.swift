public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringContractNotificationRequestItem: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Standard.Amount
        @Named("eventCode")
        public let eventCode: Adyen.Webhooks.Standard.RecurringContractNotificationRequestItem.EventCode
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("merchantReference")
        public var merchantReference: String
        @Named("originalPsp")
        public var originalPsp: String
        @Named("pspReference")
        public var pspReference: String
        public var success: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("originalReference")
        public var originalReference: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        public var reason: String?

        public init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            originalPsp: String,
            pspReference: String,
            success: String,
            additionalData: [String: String]? = nil,
            originalReference: String? = nil,
            paymentMethod: String? = nil,
            reason: String? = nil
        ) {
            self.amount = amount
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.originalPsp = originalPsp
            self.pspReference = pspReference
            self.success = success
            self.additionalData = additionalData
            self.originalReference = originalReference
            self.paymentMethod = paymentMethod
            self.reason = reason
            self.eventCode = .recurringContract
        }

        private init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventCode: Adyen.Webhooks.Standard.RecurringContractNotificationRequestItem.EventCode,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            originalPsp: String,
            pspReference: String,
            success: String,
            additionalData: [String: String]?,
            originalReference: String?,
            paymentMethod: String?,
            reason: String?
        ) {
            self.amount = amount
            self.eventCode = eventCode
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.originalPsp = originalPsp
            self.pspReference = pspReference
            self.success = success
            self.additionalData = additionalData
            self.originalReference = originalReference
            self.paymentMethod = paymentMethod
            self.reason = reason
        }
    }
}

extension Adyen.Webhooks.Standard.RecurringContractNotificationRequestItem.EventCode {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Standard.RecurringContractNotificationRequestItem {
    public enum EventCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recurringContract = "RECURRING_CONTRACT"
    }
}

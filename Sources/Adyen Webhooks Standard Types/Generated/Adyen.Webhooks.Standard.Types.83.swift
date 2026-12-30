public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundNotClearedNotificationRequestItem: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Standard.Amount
        @Named("eventCode")
        public let eventCode: Adyen.Webhooks.Standard.RefundNotClearedNotificationRequestItem.EventCode
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("merchantReference")
        public var merchantReference: String
        @Named("originalReference")
        public var originalReference: String
        @Named("pspReference")
        public var pspReference: String
        public var success: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("paymentMethod")
        public var paymentMethod: String?
        public var reason: String?

        public init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            originalReference: String,
            pspReference: String,
            success: String,
            additionalData: [String: String]? = nil,
            paymentMethod: String? = nil,
            reason: String? = nil
        ) {
            self.amount = amount
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.originalReference = originalReference
            self.pspReference = pspReference
            self.success = success
            self.additionalData = additionalData
            self.paymentMethod = paymentMethod
            self.reason = reason
            self.eventCode = .refundNotCleared
        }

        private init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventCode: Adyen.Webhooks.Standard.RefundNotClearedNotificationRequestItem.EventCode,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            originalReference: String,
            pspReference: String,
            success: String,
            additionalData: [String: String]?,
            paymentMethod: String?,
            reason: String?
        ) {
            self.amount = amount
            self.eventCode = eventCode
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.originalReference = originalReference
            self.pspReference = pspReference
            self.success = success
            self.additionalData = additionalData
            self.paymentMethod = paymentMethod
            self.reason = reason
        }
    }
}

extension Adyen.Webhooks.Standard.RefundNotClearedNotificationRequestItem.EventCode {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Standard.RefundNotClearedNotificationRequestItem {
    public enum EventCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refundNotCleared = "REFUND_NOT_CLEARED"
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportAvailableNotificationRequestItem: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Standard.Amount
        @Named("eventCode")
        public let eventCode: Adyen.Webhooks.Standard.ReportAvailableNotificationRequestItem.EventCode
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("merchantReference")
        public var merchantReference: String
        @Named("pspReference")
        public var pspReference: String
        public var reason: String
        public var success: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("originalReference")
        public var originalReference: String?
        @Named("paymentMethod")
        public var paymentMethod: String?

        public init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            pspReference: String,
            reason: String,
            success: String,
            additionalData: [String: String]? = nil,
            originalReference: String? = nil,
            paymentMethod: String? = nil
        ) {
            self.amount = amount
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.pspReference = pspReference
            self.reason = reason
            self.success = success
            self.additionalData = additionalData
            self.originalReference = originalReference
            self.paymentMethod = paymentMethod
            self.eventCode = .reportAvailable
        }

        private init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventCode: Adyen.Webhooks.Standard.ReportAvailableNotificationRequestItem.EventCode,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            pspReference: String,
            reason: String,
            success: String,
            additionalData: [String: String]?,
            originalReference: String?,
            paymentMethod: String?
        ) {
            self.amount = amount
            self.eventCode = eventCode
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.pspReference = pspReference
            self.reason = reason
            self.success = success
            self.additionalData = additionalData
            self.originalReference = originalReference
            self.paymentMethod = paymentMethod
        }
    }
}

extension Adyen.Webhooks.Standard.ReportAvailableNotificationRequestItem.EventCode {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Standard.ReportAvailableNotificationRequestItem {
    public enum EventCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reportAvailable = "REPORT_AVAILABLE"
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorisationNotificationRequestItem: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Standard.Amount
        @Named("eventCode")
        public let eventCode: Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem.EventCode
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("merchantReference")
        public var merchantReference: String
        @Named("pspReference")
        public var pspReference: String
        public var success: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        public var operations: [Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem.Operations]?
        @Named("paymentMethod")
        public var paymentMethod: String?
        public var reason: String?

        public init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            pspReference: String,
            success: String,
            additionalData: [String: String]? = nil,
            operations: [Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem.Operations]? = nil,
            paymentMethod: String? = nil,
            reason: String? = nil
        ) {
            self.amount = amount
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.pspReference = pspReference
            self.success = success
            self.additionalData = additionalData
            self.operations = operations
            self.paymentMethod = paymentMethod
            self.reason = reason
            self.eventCode = .authorisation
        }

        private init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventCode: Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem.EventCode,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            pspReference: String,
            success: String,
            additionalData: [String: String]?,
            operations: [Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem.Operations]?,
            paymentMethod: String?,
            reason: String?
        ) {
            self.amount = amount
            self.eventCode = eventCode
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.pspReference = pspReference
            self.success = success
            self.additionalData = additionalData
            self.operations = operations
            self.paymentMethod = paymentMethod
            self.reason = reason
        }
    }
}

extension Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem.EventCode {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem.Operations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAPTURE": .capture
            case "CANCEL": .cancel
            case "REFUND": .refund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capture: "CAPTURE"
        case .cancel: "CANCEL"
        case .refund: "REFUND"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem {
    public enum EventCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authorisation = "AUTHORISATION"
    }
}

extension Adyen.Webhooks.Standard.AuthorisationNotificationRequestItem {
    public enum Operations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capture
        case cancel
        case refund
        case other(String)
    }
}

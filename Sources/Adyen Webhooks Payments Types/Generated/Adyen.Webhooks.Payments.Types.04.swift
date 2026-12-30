public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Payments.PaymentNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Payments.PaymentNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            data: Adyen.Webhooks.Payments.PaymentNotificationData,
            environment: String,
            type: Adyen.Webhooks.Payments.PaymentNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Payments.PaymentNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.payment.created": .balancePlatformPaymentCreated
            case "balancePlatform.payment.updated": .balancePlatformPaymentUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformPaymentCreated: "balancePlatform.payment.created"
        case .balancePlatformPaymentUpdated: "balancePlatform.payment.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Payments.PaymentNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformPaymentCreated
        case balancePlatformPaymentUpdated
        case other(String)
    }
}

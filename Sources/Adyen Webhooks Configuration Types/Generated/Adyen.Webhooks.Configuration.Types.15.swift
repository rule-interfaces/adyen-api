public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.PaymentInstrumentNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.PaymentNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            data: Adyen.Webhooks.Configuration.PaymentInstrumentNotificationData,
            environment: String,
            type: Adyen.Webhooks.Configuration.PaymentNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.PaymentNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.paymentInstrument.created": .balancePlatformPaymentInstrumentCreated
            case "balancePlatform.paymentInstrument.updated": .balancePlatformPaymentInstrumentUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformPaymentInstrumentCreated: "balancePlatform.paymentInstrument.created"
        case .balancePlatformPaymentInstrumentUpdated: "balancePlatform.paymentInstrument.updated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.PaymentNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformPaymentInstrumentCreated
        case balancePlatformPaymentInstrumentUpdated
        case other(String)
    }
}

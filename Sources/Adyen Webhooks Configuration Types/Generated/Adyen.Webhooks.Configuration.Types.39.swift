import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardOrderItemDeliveryStatus: Hashable, Sendable, JSON.Coded {
        @Named("errorMessage")
        public var errorMessage: String?
        public var status: Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus.Status?
        @Named("trackingNumber")
        public var trackingNumber: String?

        public init(errorMessage: String? = nil, status: Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus.Status? = nil, trackingNumber: String? = nil) {
            self.errorMessage = errorMessage
            self.status = status
            self.trackingNumber = trackingNumber
        }
    }
}

extension Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "delivered": .delivered
            case "notApplicable": .notApplicable
            case "processing": .processing
            case "produced": .produced
            case "rejected": .rejected
            case "shipped": .shipped
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .delivered: "delivered"
        case .notApplicable: "notApplicable"
        case .processing: "processing"
        case .produced: "produced"
        case .rejected: "rejected"
        case .shipped: "shipped"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case delivered
        case notApplicable
        case processing
        case produced
        case rejected
        case shipped
        case unknown
        case other(String)
    }
}

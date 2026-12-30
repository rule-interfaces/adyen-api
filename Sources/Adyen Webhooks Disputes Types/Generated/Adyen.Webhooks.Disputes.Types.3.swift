public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEventNotification: Hashable, Sendable, JSON.Coded {
        public var arn: String?
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("disputedAmount")
        public var disputedAmount: Adyen.Webhooks.Disputes.Amount?
        public var id: String?
        public var status: String?
        @Named("statusDetail")
        public var statusDetail: String?
        @Named("transactionId")
        public var transactionId: String?
        public var type: Adyen.Webhooks.Disputes.DisputeEventNotification.TypeValue?

        public init(
            arn: String? = nil,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disputedAmount: Adyen.Webhooks.Disputes.Amount? = nil,
            id: String? = nil,
            status: String? = nil,
            statusDetail: String? = nil,
            transactionId: String? = nil,
            type: Adyen.Webhooks.Disputes.DisputeEventNotification.TypeValue? = nil
        ) {
            self.arn = arn
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.description = description
            self.disputedAmount = disputedAmount
            self.id = id
            self.status = status
            self.statusDetail = statusDetail
            self.transactionId = transactionId
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Disputes.DisputeEventNotification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fraud": .fraud
            case "notDelivered": .notDelivered
            case "duplicate": .duplicate
            case "notAsDescribed": .notAsDescribed
            case "cancelled": .cancelled
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraud: "fraud"
        case .notDelivered: "notDelivered"
        case .duplicate: "duplicate"
        case .notAsDescribed: "notAsDescribed"
        case .cancelled: "cancelled"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Webhooks.Disputes.DisputeEventNotification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraud
        case notDelivered
        case duplicate
        case notAsDescribed
        case cancelled
        case other
        case otherValue(String)
    }
}

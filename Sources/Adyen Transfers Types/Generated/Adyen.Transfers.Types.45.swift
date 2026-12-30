public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalReviewTrackingData: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Transfers.InternalReviewTrackingData.Status
        public let type: Adyen.Transfers.InternalReviewTrackingData.TypeValue
        public var reason: String?

        public init(status: Adyen.Transfers.InternalReviewTrackingData.Status, reason: String? = nil) {
            self.status = status
            self.reason = reason
            self.type = .internalReview
        }

        private init(status: Adyen.Transfers.InternalReviewTrackingData.Status, type: Adyen.Transfers.InternalReviewTrackingData.TypeValue, reason: String?) {
            self.status = status
            self.type = type
            self.reason = reason
        }
    }
}

extension Adyen.Transfers.InternalReviewTrackingData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Adyen.Transfers.InternalReviewTrackingData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.InternalReviewTrackingData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case failed
        case other(String)
    }
}

extension Adyen.Transfers.InternalReviewTrackingData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalReview
    }
}

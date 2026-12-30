public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTrackingData: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Transfers.ConfirmationTrackingData.Status
        public let type: Adyen.Transfers.ConfirmationTrackingData.TypeValue

        public init(status: Adyen.Transfers.ConfirmationTrackingData.Status) {
            self.status = status
            self.type = .confirmation
        }

        private init(status: Adyen.Transfers.ConfirmationTrackingData.Status, type: Adyen.Transfers.ConfirmationTrackingData.TypeValue) {
            self.status = status
            self.type = type
        }
    }
}

extension Adyen.Transfers.ConfirmationTrackingData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credited": .credited
            case "accepted": .accepted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credited: "credited"
        case .accepted: "accepted"
        case .other(let value): value
        }
    }
}

extension Adyen.Transfers.ConfirmationTrackingData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.ConfirmationTrackingData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credited
        case accepted
        case other(String)
    }
}

extension Adyen.Transfers.ConfirmationTrackingData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case confirmation
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PinChangeResponse: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Configuration.PinChangeResponse.Status

        public init(status: Adyen.Configuration.PinChangeResponse.Status) {
            self.status = status
        }
    }
}

extension Adyen.Configuration.PinChangeResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "pending": .pending
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .pending: "pending"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.PinChangeResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case pending
        case unavailable
        case other(String)
    }
}

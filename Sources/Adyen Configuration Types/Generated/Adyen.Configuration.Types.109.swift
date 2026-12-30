public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Configuration.Schedule.TypeValue

        public init(type: Adyen.Configuration.Schedule.TypeValue) {
            self.type = type
        }
    }
}

extension Adyen.Configuration.Schedule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekdays": .weekdays
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekdays: "weekdays"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.Schedule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekdays
        case weekly
        case monthly
        case other(String)
    }
}

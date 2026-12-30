public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DayOfWeekRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.DayOfWeekRestriction.Value]?

        public init(operation: String, value: [Adyen.Configuration.DayOfWeekRestriction.Value]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.DayOfWeekRestriction.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "friday": .friday
            case "monday": .monday
            case "saturday": .saturday
            case "sunday": .sunday
            case "thursday": .thursday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .friday: "friday"
        case .monday: "monday"
        case .saturday: "saturday"
        case .sunday: "sunday"
        case .thursday: "thursday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.DayOfWeekRestriction {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case friday
        case monday
        case saturday
        case sunday
        case thursday
        case tuesday
        case wednesday
        case other(String)
    }
}

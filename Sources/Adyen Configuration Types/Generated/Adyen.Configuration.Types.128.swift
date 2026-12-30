public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duration: Hashable, Sendable, JSON.Coded {
        public var unit: Adyen.Configuration.Duration.Unit?
        public var value: Int32?

        public init(unit: Adyen.Configuration.Duration.Unit? = nil, value: Int32? = nil) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Adyen.Configuration.Duration.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "days": .days
            case "hours": .hours
            case "minutes": .minutes
            case "months": .months
            case "weeks": .weeks
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .days: "days"
        case .hours: "hours"
        case .minutes: "minutes"
        case .months: "months"
        case .weeks: "weeks"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.Duration {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case days
        case hours
        case minutes
        case months
        case weeks
        case other(String)
    }
}

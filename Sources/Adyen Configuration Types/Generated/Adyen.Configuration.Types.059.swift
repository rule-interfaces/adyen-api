import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRuleInterval: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Configuration.TransactionRuleInterval.TypeValue
        @Named("dayOfMonth")
        public var dayOfMonth: Int32?
        @Named("dayOfWeek")
        public var dayOfWeek: Adyen.Configuration.TransactionRuleInterval.DayOfWeek?
        public var duration: Adyen.Configuration.Duration?
        @Named("timeOfDay")
        public var timeOfDay: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            type: Adyen.Configuration.TransactionRuleInterval.TypeValue,
            dayOfMonth: Int32? = nil,
            dayOfWeek: Adyen.Configuration.TransactionRuleInterval.DayOfWeek? = nil,
            duration: Adyen.Configuration.Duration? = nil,
            timeOfDay: String? = nil,
            timeZone: String? = nil
        ) {
            self.type = type
            self.dayOfMonth = dayOfMonth
            self.dayOfWeek = dayOfWeek
            self.duration = duration
            self.timeOfDay = timeOfDay
            self.timeZone = timeZone
        }
    }
}

extension Adyen.Configuration.TransactionRuleInterval.DayOfWeek {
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

extension Adyen.Configuration.TransactionRuleInterval.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "lifetime": .lifetime
            case "monthly": .monthly
            case "perTransaction": .perTransaction
            case "rolling": .rolling
            case "sliding": .sliding
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .lifetime: "lifetime"
        case .monthly: "monthly"
        case .perTransaction: "perTransaction"
        case .rolling: "rolling"
        case .sliding: "sliding"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransactionRuleInterval {
    public enum DayOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Adyen.Configuration.TransactionRuleInterval {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case lifetime
        case monthly
        case perTransaction
        case rolling
        case sliding
        case weekly
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SweepSchedule: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Configuration.SweepSchedule.TypeValue
        @Named("cronExpression")
        public var cronExpression: String?

        public init(type: Adyen.Configuration.SweepSchedule.TypeValue, cronExpression: String? = nil) {
            self.type = type
            self.cronExpression = cronExpression
        }
    }
}

extension Adyen.Configuration.SweepSchedule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            case "balance": .balance
            case "cron": .cron
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .balance: "balance"
        case .cron: "cron"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.SweepSchedule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case balance
        case cron
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTopUpTrigger: Hashable, Sendable, JSON.Coded {
        public var schedule: Adyen.Webhooks.Configuration.WebhookTopUpTrigger.Schedule?
        public var threshold: Adyen.Webhooks.Configuration.WebhookAmount?

        public init(schedule: Adyen.Webhooks.Configuration.WebhookTopUpTrigger.Schedule? = nil, threshold: Adyen.Webhooks.Configuration.WebhookAmount? = nil) {
            self.schedule = schedule
            self.threshold = threshold
        }
    }
}

extension Adyen.Webhooks.Configuration.WebhookTopUpTrigger.Schedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly": .monthly
            case "weekdays": .weekdays
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthly: "monthly"
        case .weekdays: "weekdays"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.WebhookTopUpTrigger {
    public enum Schedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthly
        case weekdays
        case weekly
        case other(String)
    }
}

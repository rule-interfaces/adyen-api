public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceWebhookSetting: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var id: String
        public var status: String
        public var target: Adyen.Configuration.Target
        public let type: Adyen.Configuration.BalanceWebhookSetting.TypeValue
        public var conditions: [Adyen.Configuration.Condition]?

        public init(currency: String, id: String, status: String, target: Adyen.Configuration.Target, conditions: [Adyen.Configuration.Condition]? = nil) {
            self.currency = currency
            self.id = id
            self.status = status
            self.target = target
            self.conditions = conditions
            self.type = .balance
        }

        private init(
            currency: String,
            id: String,
            status: String,
            target: Adyen.Configuration.Target,
            type: Adyen.Configuration.BalanceWebhookSetting.TypeValue,
            conditions: [Adyen.Configuration.Condition]?
        ) {
            self.currency = currency
            self.id = id
            self.status = status
            self.target = target
            self.type = type
            self.conditions = conditions
        }
    }
}

extension Adyen.Configuration.BalanceWebhookSetting.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.BalanceWebhookSetting {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balance
    }
}

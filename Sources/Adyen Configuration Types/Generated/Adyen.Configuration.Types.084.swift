import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Condition: Hashable, Sendable, JSON.Coded {
        @Named("balanceType")
        public var balanceType: Adyen.Configuration.Condition.BalanceType
        @Named("conditionType")
        public var conditionType: Adyen.Configuration.Condition.ConditionType
        public var value: Int64

        public init(balanceType: Adyen.Configuration.Condition.BalanceType, conditionType: Adyen.Configuration.Condition.ConditionType, value: Int64) {
            self.balanceType = balanceType
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Adyen.Configuration.Condition.BalanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balance": .balance
            case "available": .available
            case "pending": .pending
            case "reserved": .reserved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balance: "balance"
        case .available: "available"
        case .pending: "pending"
        case .reserved: "reserved"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.Condition.ConditionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "greaterThan": .greaterThan
            case "greaterThanOrEqual": .greaterThanOrEqual
            case "lessThan": .lessThan
            case "lessThanOrEqual": .lessThanOrEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greaterThan: "greaterThan"
        case .greaterThanOrEqual: "greaterThanOrEqual"
        case .lessThan: "lessThan"
        case .lessThanOrEqual: "lessThanOrEqual"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.Condition {
    public enum BalanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balance
        case available
        case pending
        case reserved
        case other(String)
    }
}

extension Adyen.Configuration.Condition {
    public enum ConditionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case greaterThanOrEqual
        case lessThan
        case lessThanOrEqual
        case other(String)
    }
}

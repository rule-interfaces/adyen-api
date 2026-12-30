public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CounterpartyTypesRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.CounterpartyTypesRestriction.Value]?

        public init(operation: String, value: [Adyen.Configuration.CounterpartyTypesRestriction.Value]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.CounterpartyTypesRestriction.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balanceAccount": .balanceAccount
            case "bankAccount": .bankAccount
            case "card": .card
            case "transferInstrument": .transferInstrument
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balanceAccount: "balanceAccount"
        case .bankAccount: "bankAccount"
        case .card: "card"
        case .transferInstrument: "transferInstrument"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.CounterpartyTypesRestriction {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balanceAccount
        case bankAccount
        case card
        case transferInstrument
        case other(String)
    }
}

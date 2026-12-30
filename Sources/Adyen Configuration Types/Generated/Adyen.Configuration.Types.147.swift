public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceAccountTypesRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.SourceAccountTypesRestriction.Value]?

        public init(operation: String, value: [Adyen.Configuration.SourceAccountTypesRestriction.Value]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.SourceAccountTypesRestriction.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balanceAccount": .balanceAccount
            case "businessAccount": .businessAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balanceAccount: "balanceAccount"
        case .businessAccount: "businessAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.SourceAccountTypesRestriction {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balanceAccount
        case businessAccount
        case other(String)
    }
}

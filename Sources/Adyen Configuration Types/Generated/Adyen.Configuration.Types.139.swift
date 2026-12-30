public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchingValuesRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.MatchingValuesRestriction.Value]?

        public init(operation: String, value: [Adyen.Configuration.MatchingValuesRestriction.Value]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.MatchingValuesRestriction.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acquirerId": .acquirerId
            case "amount": .amount
            case "currency": .currency
            case "merchantId": .merchantId
            case "merchantName": .merchantName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acquirerId: "acquirerId"
        case .amount: "amount"
        case .currency: "currency"
        case .merchantId: "merchantId"
        case .merchantName: "merchantName"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.MatchingValuesRestriction {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acquirerId
        case amount
        case currency
        case merchantId
        case merchantName
        case other(String)
    }
}

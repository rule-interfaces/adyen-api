public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringMatch: Hashable, Sendable, JSON.Coded {
        public var operation: Adyen.Configuration.StringMatch.Operation?
        public var value: String?

        public init(operation: Adyen.Configuration.StringMatch.Operation? = nil, value: String? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.StringMatch.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contains": .contains
            case "endsWith": .endsWith
            case "isEqualTo": .isEqualTo
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "contains"
        case .endsWith: "endsWith"
        case .isEqualTo: "isEqualTo"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.StringMatch {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case endsWith
        case isEqualTo
        case startsWith
        case other(String)
    }
}

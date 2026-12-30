public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationFacts: Hashable, Sendable, JSON.Coded {
        public var reasons: [String]?
        public var result: Adyen.Webhooks.Configuration.ValidationFacts.Result?
        public var type: String?

        public init(reasons: [String]? = nil, result: Adyen.Webhooks.Configuration.ValidationFacts.Result? = nil, type: String? = nil) {
            self.reasons = reasons
            self.result = result
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Configuration.ValidationFacts.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid": .invalid
            case "notApplicable": .notApplicable
            case "notValidated": .notValidated
            case "valid": .valid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalid: "invalid"
        case .notApplicable: "notApplicable"
        case .notValidated: "notValidated"
        case .valid: "valid"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.ValidationFacts {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalid
        case notApplicable
        case notValidated
        case valid
        case other(String)
    }
}

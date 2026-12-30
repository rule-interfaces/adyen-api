public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phone: Hashable, Sendable, JSON.Coded {
        public var number: String
        public var type: Adyen.Webhooks.Relayed.Authorisation.Phone.TypeValue

        public init(number: String, type: Adyen.Webhooks.Relayed.Authorisation.Phone.TypeValue) {
            self.number = number
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.Phone.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "landline": .landline
            case "mobile": .mobile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .landline: "landline"
        case .mobile: "mobile"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.Phone {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case landline
        case mobile
        case other(String)
    }
}

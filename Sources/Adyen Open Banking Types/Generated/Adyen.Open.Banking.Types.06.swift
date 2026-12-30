public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountParty: Hashable, Sendable, JSON.Coded {
        public var identity: Adyen.Open.Banking.Identity
        public var role: Adyen.Open.Banking.AccountParty.Role

        public init(identity: Adyen.Open.Banking.Identity, role: Adyen.Open.Banking.AccountParty.Role) {
            self.identity = identity
            self.role = role
        }
    }
}

extension Adyen.Open.Banking.AccountParty.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOLDER": .holder
            case "AUTHORIZED_USER": .authorizedUser
            case "OTHER": .other
            case "UNKNOWN": .unknown
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .holder: "HOLDER"
        case .authorizedUser: "AUTHORIZED_USER"
        case .other: "OTHER"
        case .unknown: "UNKNOWN"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Open.Banking.AccountParty {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case holder
        case authorizedUser
        case other
        case unknown
        case otherValue(String)
    }
}

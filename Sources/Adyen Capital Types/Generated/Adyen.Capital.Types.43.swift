import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct USLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("routingNumber")
        public var routingNumber: String
        @Named("accountType")
        public var accountType: Adyen.Capital.USLocalAccountIdentification.AccountType?

        public init(type: String, accountNumber: String, routingNumber: String, accountType: Adyen.Capital.USLocalAccountIdentification.AccountType? = nil) {
            self.type = type
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.accountType = accountType
        }
    }
}

extension Adyen.Capital.USLocalAccountIdentification.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "savings": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .savings: "savings"
        case .other(let value): value
        }
    }
}

extension Adyen.Capital.USLocalAccountIdentification {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}
